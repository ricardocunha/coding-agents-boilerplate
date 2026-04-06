# Coding Patterns Reference

Capture recurring patterns from your codebase here. Store in Confluence, Notion, or `docs/` for Claude to reference. This prevents Claude from guessing patterns and ensures consistency across the team.

---

## How to Use This Document

1. When Claude writes code that does not match your patterns, correct it and add the pattern here
2. Reference this file from CLAUDE.md: `See docs/templates/coding-patterns.md for code patterns`
3. Organize by category. Each pattern shows: **When to use**, **Example**, and **Anti-pattern**

---

## API Endpoint Pattern

### When to Use
Every new API route handler.

### Example
```typescript
// src/app/api/users/[id]/route.ts

import { NextRequest, NextResponse } from 'next/server'
import { z } from 'zod'
import { getUserById, updateUser } from '@/services/user.service'
import { withAuth } from '@/lib/auth'
import { AppError } from '@/lib/errors'

const UpdateUserSchema = z.object({
  name: z.string().min(1).max(100).optional(),
  email: z.string().email().optional(),
})

export const GET = withAuth(async (req: NextRequest, { params }) => {
  const user = await getUserById(params.id)
  if (!user) {
    throw new AppError('User not found', 'NOT_FOUND', 404)
  }
  return NextResponse.json(user)
})

export const PATCH = withAuth(async (req: NextRequest, { params }) => {
  const body = UpdateUserSchema.parse(await req.json())
  const user = await updateUser(params.id, body)
  return NextResponse.json(user)
})
```

### Anti-Pattern
```typescript
// BAD: No validation, no error handling, business logic in handler
export async function GET(req, { params }) {
  const db = await getDb()
  const user = await db.query('SELECT * FROM users WHERE id = $1', [params.id])
  return Response.json(user.rows[0])
}
```

### Rules
- Always validate input with Zod
- Always wrap with `withAuth` middleware
- Never access the database directly — use the service layer
- Use `AppError` for business errors with proper HTTP status codes

---

## Service Layer Pattern

### When to Use
All business logic that involves data access or external services.

### Example
```typescript
// src/services/user.service.ts

import { db } from '@/lib/db'
import { AppError } from '@/lib/errors'
import { logger } from '@/lib/logger'

export async function getUserById(id: string) {
  return db.user.findUnique({ where: { id } })
}

export async function updateUser(id: string, data: { name?: string; email?: string }) {
  const existing = await db.user.findUnique({ where: { id } })
  if (!existing) {
    throw new AppError('User not found', 'NOT_FOUND', 404)
  }

  if (data.email && data.email !== existing.email) {
    const conflict = await db.user.findUnique({ where: { email: data.email } })
    if (conflict) {
      throw new AppError('Email already in use', 'CONFLICT', 409)
    }
  }

  logger.info('Updating user', { userId: id, fields: Object.keys(data) })

  return db.user.update({ where: { id }, data })
}
```

### Rules
- One service file per domain entity
- Services throw `AppError` — they never return HTTP responses
- Services log important operations
- Services check business rules (uniqueness, permissions, state transitions)

---

## React Component Pattern

### When to Use
All new UI components.

### Example
```tsx
// src/components/features/user-card.tsx

'use client'

import { type User } from '@/types'
import { Card, CardHeader, CardContent } from '@/components/ui/card'
import { Avatar } from '@/components/ui/avatar'
import { formatDate } from '@/lib/utils'

interface UserCardProps {
  user: User
  onEdit?: (id: string) => void
}

export function UserCard({ user, onEdit }: UserCardProps) {
  return (
    <Card>
      <CardHeader>
        <Avatar src={user.avatarUrl} alt={user.name} />
        <h3>{user.name}</h3>
      </CardHeader>
      <CardContent>
        <p>{user.email}</p>
        <p>Joined {formatDate(user.createdAt)}</p>
        {onEdit && (
          <button onClick={() => onEdit(user.id)}>Edit</button>
        )}
      </CardContent>
    </Card>
  )
}
```

### Rules
- Use named exports (not default exports)
- Define props with an interface, not inline types
- Use `'use client'` only when the component needs interactivity
- Compose from `ui/` base components
- Keep components under 100 lines — extract sub-components if longer

---

## Error Handling Pattern

### When to Use
Every function that can fail.

### Example
```typescript
// src/lib/errors.ts

export class AppError extends Error {
  constructor(
    message: string,
    public code: string,
    public statusCode: number = 500,
    public details?: Record<string, unknown>,
  ) {
    super(message)
    this.name = 'AppError'
  }
}

// Usage in service:
throw new AppError('Invoice already paid', 'ALREADY_PAID', 409)

// Usage in API handler (caught by global error handler):
// The withAuth wrapper catches AppError and returns proper HTTP responses
```

### Anti-Pattern
```typescript
// BAD: Bare try-catch that swallows errors
try {
  await doSomething()
} catch (e) {
  console.log('error')
  return null
}
```

### Rules
- Never catch and swallow errors silently
- Use `AppError` for known business errors
- Let unexpected errors bubble up to the global handler
- Log errors with context (user ID, request ID, operation name)

---

## Test Pattern

### When to Use
Every new behavior or bug fix.

### Example
```typescript
// src/services/__tests__/user.service.test.ts

import { describe, it, expect, beforeEach } from 'vitest'
import { getUserById, updateUser } from '../user.service'
import { createTestUser, resetDatabase } from '@/test/helpers'

describe('updateUser', () => {
  beforeEach(async () => {
    await resetDatabase()
  })

  it('updates user name', async () => {
    // Arrange
    const user = await createTestUser({ name: 'Alice' })

    // Act
    const updated = await updateUser(user.id, { name: 'Bob' })

    // Assert
    expect(updated.name).toBe('Bob')
    expect(updated.email).toBe(user.email) // unchanged
  })

  it('rejects duplicate email', async () => {
    // Arrange
    await createTestUser({ email: 'taken@example.com' })
    const user = await createTestUser({ email: 'me@example.com' })

    // Act & Assert
    await expect(
      updateUser(user.id, { email: 'taken@example.com' })
    ).rejects.toThrow('Email already in use')
  })
})
```

### Rules
- Use Arrange-Act-Assert structure
- Test behavior, not implementation
- One assertion per test when possible
- Use descriptive test names: "rejects duplicate email", not "test case 2"
- Use factory functions (`createTestUser`) instead of raw SQL
- Clean up state in `beforeEach`, not `afterEach`

---

## Database Migration Pattern

### When to Use
Every schema change.

### Example
```sql
-- migrations/20250115_add_user_avatar.sql

-- Up
ALTER TABLE users ADD COLUMN avatar_url TEXT;
CREATE INDEX idx_users_avatar ON users (avatar_url) WHERE avatar_url IS NOT NULL;

-- Down
DROP INDEX IF EXISTS idx_users_avatar;
ALTER TABLE users DROP COLUMN IF EXISTS avatar_url;
```

### Rules
- Every migration must have an up and a down
- Never modify data in a migration — use a separate data migration script
- Add indexes for columns used in WHERE, JOIN, or ORDER BY
- Use partial indexes when most rows have NULL

---

## Environment Variable Pattern

### When to Use
Any configuration that changes between environments.

### Example
```typescript
// src/lib/env.ts

import { z } from 'zod'

const envSchema = z.object({
  DATABASE_URL: z.string().url(),
  REDIS_URL: z.string().url(),
  JWT_SECRET: z.string().min(32),
  STRIPE_SECRET_KEY: z.string().startsWith('sk_'),
  SENTRY_DSN: z.string().url().optional(),
  NODE_ENV: z.enum(['development', 'staging', 'production']).default('development'),
})

export const env = envSchema.parse(process.env)
```

### Rules
- Validate all env vars at startup — fail fast, not at runtime
- Use Zod for validation and type safety
- Never use `process.env.X` directly in business logic — import from `env.ts`
- Document required vars in `.env.example`
- Secrets never go in code — always in env vars or a secrets manager

---

## Adding New Patterns

When you find a recurring pattern in your codebase:

1. Add a new section to this document following the format above
2. Include: **When to Use**, **Example**, **Anti-Pattern** (optional), **Rules**
3. Keep examples short — 20-40 lines of code
4. Reference the pattern in CLAUDE.md or `.claude/rules/` if Claude keeps getting it wrong
