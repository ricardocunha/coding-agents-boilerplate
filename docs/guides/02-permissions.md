# Permissions: Allow, Deny, Ask

## How Permissions Work

Claude Code asks for permission before running tools that could change your system. You control what it can do through three lists:

- **allow**: Claude can run these tools without asking. No confirmation needed.
- **deny**: Claude cannot run these tools at all. They are blocked completely.
- **ask**: Claude must ask you before running these tools. This is the default for most tools.

## Where to Set Permissions

Permissions live in `settings.json` files. They are checked in this order (first match wins):

| Level | File | Who Uses It | Shared? |
|-------|------|------------|---------|
| Managed | `/etc/claude-code/managed-settings.json` | IT/Security team | System-wide |
| User | `~/.claude/settings.json` | You, across all projects | No |
| Project | `.claude/settings.json` | Your team, for this project | Yes (git) |
| Local | `.claude/settings.local.json` | You, for this project only | No (gitignored) |

## Permission Format

```json
{
  "permissions": {
    "allow": [
      "Read",
      "Glob",
      "Grep",
      "Bash(npm test)",
      "Bash(git status)",
      "WebFetch(domain:docs.example.com)"
    ],
    "deny": [
      "Bash(rm -rf *)",
      "Bash(sudo *)"
    ]
  }
}
```

## Pattern Syntax

| Pattern | Meaning | Example |
|---------|---------|---------|
| `Tool` | Allow the whole tool | `Read` allows reading any file |
| `Bash(command)` | Allow a specific command | `Bash(npm test)` |
| `Bash(prefix *)` | Allow commands starting with prefix | `Bash(git *)` allows all git commands |
| `WebFetch(domain:X)` | Allow fetching from a domain | `WebFetch(domain:api.github.com)` |
| `Read(path)` | Allow reading a specific path | `Read(/home/user/project/**)` |

## Common Setups

**For a Node.js project:**
```json
"allow": [
  "Read", "Glob", "Grep",
  "Bash(npm test)", "Bash(npm run *)",
  "Bash(npx prettier *)", "Bash(npx eslint *)",
  "Bash(git status)", "Bash(git log *)", "Bash(git diff *)"
]
```

**Block dangerous commands (project-level):**
```json
"deny": [
  "Bash(rm -rf /)", "Bash(rm -rf ~)", "Bash(sudo *)",
  "Bash(curl * | bash)", "Bash(wget * | bash)"
]
```

## How Merging Works

More specific scopes override broader ones:

- If **project** allows `Bash(npm test)` and **local** denies it, the result is denied.
- If **managed** denies `Bash(sudo *)`, it is denied everywhere. No override is possible.
- If nothing matches, Claude will ask you. That is the default behavior.

## Tips

- Start with few permissions. Add more as you find yourself clicking "allow" repeatedly.
- Put team-wide permissions in `.claude/settings.json` (committed to git).
- Put personal permissions in `.claude/settings.local.json` (gitignored).
- Use managed settings for company-wide security policies.
- Review your allow list periodically. Remove permissions you no longer need.
