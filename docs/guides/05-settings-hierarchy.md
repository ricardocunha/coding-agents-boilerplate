# Settings Hierarchy

## Overview

Claude Code reads settings from four levels. Each level has a different purpose and audience. Settings from more specific levels override broader levels.

## The Four Levels

```
Managed (highest priority -- cannot be overridden)
  └── User (your personal settings)
       └── Project (team settings, committed to git)
            └── Local (your local overrides, gitignored)
```

### 1. Managed Settings (IT/Security)

**File**: `/etc/claude-code/managed-settings.json` (Linux)
- macOS: `/Library/Application Support/ClaudeCode/managed-settings.json`
- Windows: `C:\ProgramData\ClaudeCode\managed-settings.json`

**Purpose**: Company-wide security policies that no one can override.

**What goes here**:
- Blocked tools and commands (deny list)
- Allowed AI models
- Required hooks for compliance
- Session retention policies

**Who manages it**: IT team or security team. Deployed via system configuration management.

You can also create a `managed-settings.d/` directory next to the file for drop-in fragments. Files are sorted alphabetically and merged.

### 2. User Settings (Personal, All Projects)

**File**: `~/.claude/settings.json`

**Purpose**: Your personal preferences that apply to every project.

**What goes here**:
- Default permissions you always want (Read, Glob, Grep)
- Preferred model selection
- Token conservation strategies
- Personal code style preferences

**Example**:
```json
{
  "permissions": {
    "allow": ["Read", "Glob", "Grep"]
  },
  "env": {
    "ANTHROPIC_MODEL": "claude-sonnet-4-20250514"
  }
}
```

### 3. Project Settings (Team, This Project)

**File**: `.claude/settings.json`

**Purpose**: Team conventions for this specific project. Committed to git so everyone shares them.

**What goes here**:
- Project-specific permissions (test commands, linting)
- Hooks for quality enforcement
- Deny rules for dangerous commands
- Shared environment variables

### 4. Local Settings (Personal, This Project)

**File**: `.claude/settings.local.json`

**Purpose**: Your personal overrides for this project. Gitignored. Never shared.

**What goes here**:
- Domain-specific WebFetch permissions for your dev tools
- Local environment variables
- Permissions for tools only you use
- Overrides for project settings that do not fit your workflow

## Priority Rules

| Scenario | Result |
|----------|--------|
| Managed denies `Bash(sudo *)` | Denied everywhere. No override possible. |
| User allows `Read`, Project does not mention it | Allowed. User setting applies. |
| Project allows `Bash(npm test)`, Local denies it | Denied. Local is more specific. |
| Nothing matches | Claude asks you at runtime. |

## What Goes Where (Quick Reference)

| Setting | Where |
|---------|-------|
| "Never use sudo" | Managed |
| "I always want Read access" | User |
| "Our team uses npm test" | Project |
| "I need access to my local API" | Local |

## Tips

- Keep managed settings minimal. Only include security essentials.
- Put shared quality tools in project settings.
- Keep personal tweaks in user or local settings.
- Use `env` in settings to pass environment variables to Claude without polluting `.env` files.
- When debugging permission issues, check all four levels. The first match wins.
