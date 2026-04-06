# Skills and Commands

## What are Skills?

Skills are reusable prompts that tell Claude how to handle specific tasks. They are like templates for complex workflows. When you type `/skill-name`, Claude loads the skill instructions and follows them.

## Where Skills Live

| Location | Scope |
|----------|-------|
| `~/.claude/skills/` | Personal skills, available everywhere |
| `.claude/skills/` | Project skills, shared with team |

Each skill is a directory with a `SKILL.md` file:
```
.claude/skills/
├── review-sonar/
│   └── SKILL.md
├── tdd/
│   └── SKILL.md
└── interview-me/
    └── SKILL.md
```

## SKILL.md Format

```markdown
---
name: my-skill
description: What this skill does. Claude reads this to decide when to trigger it automatically.
---

# My Skill

Instructions for Claude to follow when this skill is activated.
```

### Frontmatter Fields

| Field | Description |
|-------|-------------|
| `name` | Skill name (used as `/name`) |
| `description` | When and why to use this skill. Be specific -- Claude uses this to decide if it should trigger the skill automatically |

## Skills Included in This Boilerplate

### Quality and Security
| Skill | Purpose |
|-------|---------|
| `/review-sonar` | Code review with SonarQube standards, 80% coverage target |
| `/test-playwright` | Run Playwright end-to-end tests |
| `/check-dependencies` | Find security vulnerabilities in dependencies |
| `/detect-secrets` | Find hardcoded secrets in the codebase |
| `/semgrep-scan` | Static analysis for bugs and security issues |

### Planning and Requirements
| Skill | Purpose |
|-------|---------|
| `/interview-me` | Stress-test your plan with tough questions |
| `/write-a-prd` | Create a PRD through interview and exploration |
| `/prd-to-issues` | Break a PRD into GitHub issues (vertical slices) |

### Development Workflow
| Skill | Purpose |
|-------|---------|
| `/tdd` | Test-driven development (red-green-refactor) |
| `/tlc-spec-driven` | Full 4-phase workflow: specify, design, tasks, execute |

### Architecture
| Skill | Purpose |
|-------|---------|
| `/coupling-analysis` | Analyze module dependencies and coupling |
| `/technical-design-doc` | Create a technical design document |
| `/domain-analysis` | Map business domains using DDD |

### GitHub
| Skill | Purpose |
|-------|---------|
| `/gh-address-comments` | Address PR review comments systematically |

## Using Arguments

Some skills accept arguments:
```
/test-playwright login.spec.ts
/semgrep-scan src/auth/
/prd-to-issues docs/prd/user-auth.md
```

In the SKILL.md, use `$ARGUMENTS` to reference what the user typed after the skill name.

## Creating Your Own Skills

1. Create a directory in `.claude/skills/your-skill-name/`
2. Create `SKILL.md` with frontmatter and instructions
3. Test it by typing `/your-skill-name`

### Tips for Good Skills
- Keep the description under 250 characters
- Front-load the trigger phrase: "Use when you want to..."
- Be specific in instructions -- Claude follows them literally
- Reference files with `${CLAUDE_SKILL_DIR}` for relative paths
- Include a step-by-step process, not just goals
