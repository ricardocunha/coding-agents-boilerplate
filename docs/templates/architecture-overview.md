# Architecture Overview Template

Use this template to document your project's architecture. Fill in each section.
Store the completed version in `docs/architecture.md` or on Confluence.

---

## System Overview

**Project**: [project name]
**Type**: [monolith | modular monolith | microservices | serverless | hybrid]
**Primary Language**: [language]
**Framework**: [framework]

### One-Paragraph Summary

[Describe what the system does, who uses it, and what problem it solves. Keep it to 3-4 sentences.]

---

## High-Level Architecture

### Components

| Component | Responsibility | Technology | Location |
|-----------|---------------|------------|----------|
| Web App | User interface | React + Next.js | `src/app/` |
| API | Business logic and data access | Node.js + Express | `src/api/` |
| Database | Persistent storage | PostgreSQL | Managed (AWS RDS) |
| Cache | Session and query cache | Redis | Managed (ElastiCache) |
| Queue | Async job processing | SQS / BullMQ | `src/workers/` |
| Auth | Authentication and authorization | NextAuth / Clerk | `src/auth/` |

### Data Flow

```
User → Web App → API Gateway → API Server → Database
                                    ↓
                               Job Queue → Workers → External Services
```

### External Dependencies

| Service | Purpose | Criticality |
|---------|---------|------------|
| Stripe | Payments | Critical — app cannot function without it |
| SendGrid | Transactional email | High — users cannot reset passwords |
| S3 | File storage | Medium — uploads fail but app works |
| Sentry | Error tracking | Low — monitoring only |

---

## Directory Structure

```
src/
├── app/                    # Next.js pages and routes
│   ├── (auth)/             # Auth-related pages (login, register)
│   ├── (dashboard)/        # Protected dashboard pages
│   └── api/                # API routes
├── components/             # Shared UI components
│   ├── ui/                 # Base components (Button, Input, Card)
│   └── features/           # Feature-specific components
├── lib/                    # Shared utilities
│   ├── db.ts               # Database client
│   ├── auth.ts             # Auth helpers
│   └── utils.ts            # General utilities
├── services/               # Business logic layer
│   ├── user.service.ts     # User operations
│   └── billing.service.ts  # Billing operations
├── types/                  # TypeScript type definitions
└── workers/                # Background job processors
```

---

## Key Patterns

### API Layer
- RESTful endpoints at `/api/v1/`
- Request validation with Zod schemas
- Consistent error response format: `{ error: string, code: string, details?: object }`
- Authentication via Bearer token in Authorization header

### Database Layer
- Migrations managed by [Prisma | Drizzle | Knex]
- All queries go through the service layer — never call the database from route handlers
- Soft deletes for user-facing data (`deleted_at` column)
- UUID primary keys

### Authentication
- JWT tokens with short expiry (15 min access, 7 day refresh)
- Role-based access: `admin`, `member`, `viewer`
- Middleware checks at route level, not inside handlers

### Error Handling
- Custom error classes extend `AppError`
- Global error handler catches unhandled errors
- All errors logged to Sentry with request context
- User-facing errors never expose internal details

---

## Infrastructure

### Environments

| Environment | URL | Purpose | Deploy Trigger |
|------------|-----|---------|---------------|
| Development | localhost:3000 | Local development | Manual |
| Staging | staging.example.com | Pre-production testing | Push to `develop` |
| Production | app.example.com | Live users | Push to `main` |

### CI/CD Pipeline

```
Push → Lint → Type Check → Unit Tests → Integration Tests → Build → Deploy
```

### Monitoring

| Tool | What it Monitors |
|------|-----------------|
| Sentry | Errors and exceptions |
| Datadog / Grafana | Metrics, latency, throughput |
| PagerDuty | On-call alerting |
| Uptime Robot | Availability checks |

---

## Security

### Authentication Flow
[Describe how users authenticate — OAuth, email/password, SSO]

### Data Protection
- Encryption at rest: [yes/no, method]
- Encryption in transit: TLS 1.3
- PII handling: [where PII is stored, how it is accessed]
- Compliance: [GDPR, SOC2, HIPAA — if applicable]

### Access Control
- API keys: [how they are generated and rotated]
- Service-to-service: [mTLS, API keys, IAM roles]
- Database: [connection pooling, role-based access]

---

## Decision Log

Record important architecture decisions here. Use ADR (Architecture Decision Record) format.

| Date | Decision | Reason | Alternatives Considered |
|------|----------|--------|------------------------|
| 2025-01-15 | Use PostgreSQL over MongoDB | Relational data, strong consistency needed | MongoDB (document model not a good fit) |
| 2025-02-01 | Use BullMQ for job queue | Already using Redis, good DX | SQS (too much infra), Temporal (overkill) |

---

## Diagrams

Add architecture diagrams here. Use Mermaid syntax for version-controlled diagrams:

```mermaid
graph LR
    A[Browser] --> B[CDN]
    B --> C[Load Balancer]
    C --> D[App Server 1]
    C --> E[App Server 2]
    D --> F[Database Primary]
    E --> F
    F --> G[Database Replica]
    D --> H[Redis]
    E --> H
    D --> I[Job Queue]
    I --> J[Workers]
```

---

## How to Update This Document

- Update when architecture changes (new services, new patterns, new dependencies)
- Review quarterly — remove outdated information
- Keep it under 200 lines — link to detailed docs for deep dives
- Store on Confluence or in `docs/architecture.md` in the repo
