# Claude Code Boilerplate

A ready-to-use project template for Claude Code. Includes skills, subagents, hooks, MCP templates, and documentation. Clone it, customize it, start building.

## Quick Start

```bash
# 1. Clone
git clone https://github.com/YOUR_USER/claudecode-boilerplate.git my-project
cd my-project

# 2. Setup
bash scripts/setup.sh

# 3. Customize
# Edit CLAUDE.md with your project details
# Edit .mcp.json with your MCP server tokens
# Edit CLAUDE.local.md with your personal preferences

# 4. Start Claude Code and try:
#    /interview-me    — stress-test an idea
#    /write-a-prd     — create requirements
#    /tlc-spec-driven — full development workflow
```

---

## Table of Contents

- [Project Structure](#project-structure)
- [CLAUDE.md System](#claudemd-system)
- [Settings Hierarchy](#settings-hierarchy)
- [Permissions (Allow / Deny / Ask)](#permissions)
- [Plan Mode](#plan-mode)
- [Checkpoints and Rewind](#checkpoints-and-rewind)
- [Token Conservation](#token-conservation)
- [Skills](#skills)
- [Subagents](#subagents)
- [Hooks](#hooks)
- [MCP Servers](#mcp-servers)
- [Plugins](#plugins)
- [Spec-Driven Development](#spec-driven-development)
- [Context Management](#context-management)
- [Ecosystem and Related Projects](#ecosystem-and-related-projects)
- [License](#license)

---

## Project Structure

```
claudecode-boilerplate/
├── CLAUDE.md                       # Main project instructions (keep short!)
├── CLAUDE.local.md.example         # Template for personal overrides
├── README.md                       # This file
├── LICENSE                         # MIT
├── .gitignore
├── .mcp.json.example               # MCP server config template
├── scripts/setup.sh                # One-command setup
│
├── .claude/
│   ├── settings.json               # Team permissions and hooks
│   ├── settings.local.json         # Your local overrides (gitignored)
│   ├── rules/                      # Detailed conventions
│   │   ├── code-style.md
│   │   ├── git-workflow.md
│   │   └── testing.md
│   ├── skills/                     # 14 skills (see below)
│   │   ├── review-sonar/
│   │   ├── test-playwright/
│   │   ├── check-dependencies/
│   │   ├── detect-secrets/
│   │   ├── semgrep-scan/
│   │   ├── interview-me/
│   │   ├── write-a-prd/
│   │   ├── prd-to-issues/
│   │   ├── tdd/
│   │   ├── tlc-spec-driven/
│   │   ├── coupling-analysis/
│   │   ├── technical-design-doc/
│   │   ├── domain-analysis/
│   │   └── gh-address-comments/
│   ├── agents/                     # 8 custom subagents
│   │   ├── researcher.md
│   │   ├── implementer.md
│   │   ├── reviewer.md
│   │   ├── planner.md
│   │   ├── debugger.md
│   │   ├── security-auditor.md
│   │   ├── doc-writer.md
│   │   └── verifier.md
│   └── hooks/                      # 3 automation hooks
│       ├── block-destructive.sh
│       ├── auto-format.sh
│       └── block-secrets-in-commits.sh
│
└── docs/
    ├── guides/                     # 13 detailed guides
    │   ├── 01-getting-started.md
    │   ├── 02-permissions.md
    │   ├── 03-plan-mode.md
    │   ├── 04-checkpoints-rewind.md
    │   ├── 05-settings-hierarchy.md
    │   ├── 06-token-conservation.md
    │   ├── 07-mcp-configuration.md
    │   ├── 08-hooks.md
    │   ├── 09-plugins.md
    │   ├── 10-subagents.md
    │   ├── 11-context-management.md
    │   ├── 12-skills-and-commands.md
    │   └── 13-spec-driven-workflow.md
    ├── specs/                      # Feature specs go here
    └── templates/                  # Reusable reference docs
        ├── architecture-overview.md
        ├── coding-patterns.md
        └── implementation-checklist.md
```

---

## CLAUDE.md System

Claude reads markdown instruction files at the start of every session. They work in three tiers:

| Tier | File | Purpose | Shared? |
|------|------|---------|---------|
| Global | `~/.claude/CLAUDE.md` | Your personal rules across all projects | No |
| Project | `CLAUDE.md` | Team rules for this project | Yes (git) |
| Local | `CLAUDE.local.md` | Your personal overrides for this project | No (gitignored) |

**Priority**: Local overrides Project, which overrides Global.

**Keep it short**: Claude's system prompt already has ~50 instructions. Your CLAUDE.md gets about 100-150 instruction slots. Keep it under 80 lines. Put details in `.claude/rules/` and `docs/guides/`.

**Self-improvement**: If Claude makes a mistake and you correct it, ask Claude to update CLAUDE.md so the mistake does not happen again.

> Full guide: [docs/guides/05-settings-hierarchy.md](docs/guides/05-settings-hierarchy.md)

---

## Settings Hierarchy

Claude Code reads settings from four levels, from highest to lowest priority:

```
Managed (/etc/claude-code/managed-settings.json)     ← IT/Security, cannot be overridden
  └── User (~/.claude/settings.json)                  ← Your personal settings
       └── Project (.claude/settings.json)            ← Team settings (committed to git)
            └── Local (.claude/settings.local.json)   ← Your local overrides (gitignored)
```

### What Goes Where

| Level | Content |
|-------|---------|
| **Managed** | Security policies, blocked tools, allowed models, compliance hooks |
| **User** | Personal beliefs, reasoning strategies, default permissions, token conservation |
| **Project** | Project description, team permissions, build/test commands, hooks |
| **Local** | Personal tool permissions, local env vars, domain-specific WebFetch |

Drop-in fragments: Create a `managed-settings.d/` directory next to the managed file. Files are sorted alphabetically and merged.

> Full guide: [docs/guides/05-settings-hierarchy.md](docs/guides/05-settings-hierarchy.md)

---

## Permissions

Claude Code uses three permission levels to control what it can do:

| Level | Meaning |
|-------|---------|
| **allow** | Claude runs this without asking. No confirmation needed. |
| **deny** | Claude cannot run this at all. Blocked completely. |
| **ask** | Claude asks you before running. This is the default. |

### Configuration

```json
{
  "permissions": {
    "allow": [
      "Read",
      "Glob",
      "Grep",
      "Bash(npm test)",
      "Bash(git *)",
      "WebFetch(domain:api.github.com)"
    ],
    "deny": [
      "Bash(rm -rf /)",
      "Bash(sudo *)"
    ]
  }
}
```

### Pattern Syntax

| Pattern | Meaning |
|---------|---------|
| `Tool` | Allow the entire tool |
| `Bash(command)` | Allow a specific command |
| `Bash(prefix *)` | Allow commands starting with prefix |
| `WebFetch(domain:X)` | Allow fetching from a specific domain |

### Merging Rules

- **Managed deny** → blocked everywhere, no override possible
- **More specific scope wins** → Local overrides Project overrides User
- **No match** → Claude asks at runtime

> Full guide: [docs/guides/02-permissions.md](docs/guides/02-permissions.md)

---

## Plan Mode

Plan mode is a read-only exploration mode. Claude can read files and search code, but cannot make changes. Use it to think before you act.

**When to use**: Tasks with 3+ steps, unfamiliar code, multiple approaches possible.

**How to activate**:
- Press `Shift+Tab` twice in the CLI
- Or say: "let's plan this first"

**What happens**:
1. Claude explores the codebase (read-only)
2. Claude writes a plan
3. You approve, modify, or reject
4. Claude exits plan mode and implements

> Full guide: [docs/guides/03-plan-mode.md](docs/guides/03-plan-mode.md)

---

## Checkpoints and Rewind

Claude automatically creates git checkpoints before making changes. If something goes wrong, you can go back.

**How to rewind**:
- Press `Ctrl+Z` or say "undo that" → reverts the last tool call
- Say "rewind to before [description]" → Claude finds the right checkpoint
- Use `git log` and `git reset --soft [hash]` → manual rewind

**Best practice**: If Claude goes in the wrong direction, rewind immediately rather than trying to fix it.

> Full guide: [docs/guides/04-checkpoints-rewind.md](docs/guides/04-checkpoints-rewind.md)

---

## Token Conservation

Claude has a limited context window. Save tokens to work longer in a single session.

| Strategy | How |
|----------|-----|
| Read docs first | "Read src/auth.ts first, then add the function" |
| Short CLAUDE.md | Under 80 lines. Details in `rules/` and `docs/` |
| Use `/compact` | After finishing a task, compress the conversation |
| Delegate to subagents | Heavy exploration in a subagent saves main context |
| Progressive disclosure | Load docs only when needed with `@file` references |
| Conditional rules | Use `paths` frontmatter to load rules only for specific directories |

> Full guide: [docs/guides/06-token-conservation.md](docs/guides/06-token-conservation.md)

---

## Skills

Skills are reusable prompts for complex workflows. Type `/skill-name` to activate.

### Quality and Security

| Skill | What it Does |
|-------|-------------|
| `/review-sonar` | Code review with SonarQube standards. 80% coverage target. |
| `/test-playwright` | Run Playwright end-to-end tests |
| `/check-dependencies` | Find security vulnerabilities in dependencies |
| `/detect-secrets` | Scan for hardcoded secrets, API keys, tokens |
| `/semgrep-scan` | Static analysis for bugs and security issues |

### Planning and Requirements

| Skill | What it Does |
|-------|-------------|
| `/interview-me` | Stress-test your plan with relentless questions |
| `/write-a-prd` | Create a PRD through interview + codebase exploration |
| `/prd-to-issues` | Break a PRD into GitHub issues (vertical slices) |

### Development Workflow

| Skill | What it Does |
|-------|-------------|
| `/tdd` | Test-driven development: red-green-refactor cycle |
| `/tlc-spec-driven` | Full 4-phase workflow: specify → design → tasks → execute |

### Architecture

| Skill | What it Does |
|-------|-------------|
| `/coupling-analysis` | Analyze module dependencies and coupling risks |
| `/technical-design-doc` | Create a Technical Design Document |
| `/domain-analysis` | Map business domains using DDD strategic design |

### GitHub

| Skill | What it Does |
|-------|-------------|
| `/gh-address-comments` | Address PR review comments systematically |

Some skills accept arguments: `/test-playwright login.spec.ts`, `/semgrep-scan src/auth/`

> Full guide: [docs/guides/12-skills-and-commands.md](docs/guides/12-skills-and-commands.md)

---

## Subagents

Subagents are specialized Claude instances that handle specific tasks in their own context window.

### Included Subagents

| Agent | Purpose | Model | Can Edit Files? |
|-------|---------|-------|----------------|
| `researcher` | Deep codebase exploration and analysis | Sonnet | No (read-only) |
| `implementer` | Write code following TDD and project conventions | Inherited | Yes |
| `reviewer` | Code review for quality and security | Sonnet | No (read-only) |
| `planner` | Feature decomposition into phases, tasks, and dependencies | Sonnet | No (read-only) |
| `debugger` | Systematic root-cause analysis for bugs | Sonnet | No (read-only) |
| `security-auditor` | OWASP Top 10 audit, secret scanning, dependency checks | Sonnet | No (read-only) |
| `doc-writer` | Generate technical docs, API refs, and READMEs from code | Sonnet | No (read-only) |
| `verifier` | Check if implemented work meets acceptance criteria and quality gates | Sonnet | No (read-only) |

### Why Use Subagents?

- **Heavy exploration**: Subagent reads 100 files, only the summary enters your context
- **Parallel work**: Multiple subagents work at the same time
- **Isolation**: Subagents can run in git worktrees without affecting your files

### How to Use

```
"Use the researcher agent to explore how authentication works"
"Launch an implementer to build the login endpoint"
"Ask the reviewer to check my changes"
```

> Full guide: [docs/guides/10-subagents.md](docs/guides/10-subagents.md)

---

## Hooks

Hooks are scripts that run automatically when Claude uses a tool.

### Included Hooks

| Hook | Event | What it Does |
|------|-------|-------------|
| `block-destructive.sh` | PreToolUse → Bash | Blocks `rm -rf /`, `sudo`, `DROP DATABASE` |
| `auto-format.sh` | PostToolUse → Write/Edit | Runs Prettier, Biome, Ruff, or gofmt |
| `block-secrets-in-commits.sh` | PreToolUse → Bash | Blocks commits with hardcoded secrets |

### How Hooks Work

1. Defined in `.claude/settings.json` under `"hooks"`
2. Each hook has a **matcher** (which tool triggers it) and a **command** (what to run)
3. The script receives JSON on stdin with the tool input
4. Exit code 0 = allow, exit code 2 = block

> Full guide: [docs/guides/08-hooks.md](docs/guides/08-hooks.md)

---

## MCP Servers

MCP (Model Context Protocol) connects Claude to external tools. This boilerplate includes a template at `.mcp.json.example`.

### Supported Servers

| Server | What Claude Can Do |
|--------|-------------------|
| **GitHub** | Manage repos, issues, PRs, search code |
| **Atlassian** | Jira issues, Confluence pages, project boards |
| **Slack** | Send messages, read channels, search |
| **Notion** | Read/write pages and databases |
| **Context7** | Search up-to-date library documentation |
| **Tavily** | Web search with structured results |

### Setup

```bash
# Copy the template
cp .mcp.json.example .mcp.json

# Add servers via CLI
claude mcp add --transport http github https://api.githubcopilot.com/mcp/
claude mcp add --transport http atlassian https://mcp.atlassian.com/v1/sse
claude mcp add context7 -- npx -y @upstash/context7-mcp
```

> Full guide: [docs/guides/07-mcp-configuration.md](docs/guides/07-mcp-configuration.md)

---

## Plugins

Plugins bundle skills, agents, hooks, and MCP servers into a single package. Install one plugin instead of configuring each piece separately.

A plugin is a directory with a `plugin.json` manifest. Skills are namespaced: `/plugin-name:skill-name`.

Start with direct configuration. Bundle into a plugin when you want to share across projects.

> Full guide: [docs/guides/09-plugins.md](docs/guides/09-plugins.md)

---

## Spec-Driven Development

A structured 4-phase workflow for building features. Use `/tlc-spec-driven` to run it.

```
Phase 1: Specify   → Define requirements (use /interview-me, /write-a-prd)
Phase 2: Design    → Architecture decisions (use /technical-design-doc, /coupling-analysis)
Phase 3: Tasks     → Break into vertical slices (use /prd-to-issues)
Phase 4: Execute   → Build one task at a time (use /tdd)
```

### Key Rules

- **Auto-sizing**: Small changes (1-2 files) skip Design and Tasks phases
- **One task, one commit**: Each commit references a requirement ID
- **No scope creep**: Found something else to fix? Note it for later
- **Verify before committing**: Run tests, lint, check acceptance criteria
- **UAT for UI**: Show UI changes to the user before committing

### Execute Cycle (Per Task)

```
Plan → Implement → Verify → Commit
```

### Parallel Execution

Tasks without dependencies can run in parallel using separate subagents and git worktrees.

> Full guide: [docs/guides/13-spec-driven-workflow.md](docs/guides/13-spec-driven-workflow.md)

---

## Context Management

| Command | What it Does |
|---------|-------------|
| `/compact` | Compress conversation to free up context space |
| `/context` | Show how much context window is used |

**Tips**:
- Use `/compact` between tasks
- Delegate heavy exploration to subagents
- Start a new session when stuck
- CLAUDE.md survives compaction — keep important instructions there

> Full guide: [docs/guides/11-context-management.md](docs/guides/11-context-management.md)

---

## Customizing This Boilerplate

### After Cloning

1. Edit `CLAUDE.md` — replace placeholders with your project details
2. Edit `.claude/settings.json` — adjust permissions for your stack
3. Remove skills you do not need
4. Add skills for your specific workflows
5. Configure MCP servers for your tools

### Adding a New Skill

1. Create `.claude/skills/my-skill/SKILL.md`
2. Add frontmatter: `name`, `description`
3. Write step-by-step instructions
4. Test with `/my-skill`

### Adding a New Subagent

1. Create `.claude/agents/my-agent.md`
2. Add frontmatter: `name`, `description`, `model`, `tools`
3. Write the system prompt
4. Claude will auto-delegate when the task matches the description

---

## Ecosystem and Related Projects

This boilerplate draws inspiration from and works well alongside these projects:

### Frameworks and Methodologies

| Project | Description | Best For |
|---------|-------------|----------|
| [Get Shit Done (GSD)](https://github.com/gsd-build/get-shit-done) | Meta-prompting and context engineering system with 26 agents, 80+ commands, and wave-based parallel execution. Prevents "context rot" by giving each agent a fresh 200k-token context. Works across 12+ AI runtimes. | Large projects needing structured planning, multi-agent orchestration, and persistent state tracking. Full project lifecycle from discovery to shipping. |
| [gstack](https://github.com/garrytan/gstack) | Software factory by Garry Tan (YC) with 30+ skills, a persistent headless browser for QA, and a sprint model (Think → Plan → Build → Review → Test → Ship → Reflect). Includes browser automation with anti-bot stealth, multi-AI review, and parallel sprint support. | Full-stack projects needing browser testing, design review, and production deployment workflows. Supports 10-15 parallel Claude Code sessions. |
| [Superpowers](https://github.com/obra/superpowers) | Composable skills framework and development methodology with 14+ skills. Focuses on structured planning, TDD, YAGNI, and autonomous subagent execution. Agent "steps back and asks what you're really trying to do" before coding. | Teams wanting a methodical approach: assess requirements → present design in digestible chunks → create clear implementation plans → autonomous execution with review. |
| [OpenSpec](https://github.com/Fission-AI/OpenSpec) | Lightweight specification framework for AI-native spec-driven development. Artifact-guided workflow (propose → apply → archive) with schema-based customizable workflows. Supports 24+ AI coding assistants. | Spec-driven teams wanting a standardized proposal → specs → design → tasks pipeline. Works well for brownfield projects and enterprise environments. |

### Templates and References

| Project | Description |
|---------|-------------|
| [claude-md-templates](https://github.com/abhishekray07/claude-md-templates) | CLAUDE.md starter kit with three-tier hierarchy, token budget principles, and project templates for Next.js and FastAPI |
| [ai-coding-project-boilerplate](https://github.com/shinpr/ai-coding-project-boilerplate) | TypeScript boilerplate with 26 agents, 18 commands, 14 skills, scale detection, and multi-language support |
| [Tech Leads Club agent-skills](https://github.com/tech-leads-club/agent-skills) | Curated skill registry (CC-BY-4.0). Skills in this boilerplate: `tlc-spec-driven`, `coupling-analysis`, `technical-design-doc`, `domain-analysis`, `gh-address-comments` |

### How They Compare

| Feature | This Boilerplate | GSD | gstack | Superpowers | OpenSpec |
|---------|-----------------|-----|--------|-------------|---------|
| Skills | 14 | 80+ commands | 30+ | 14+ | 4 workflows |
| Agents | 3 | 26 | Multi-host | Subagent execution | N/A |
| Browser Testing | Playwright skill | N/A | Built-in headless browser | N/A | N/A |
| Spec Workflow | 4 phases | 7-step lifecycle | Sprint model | 4-phase | Propose → Apply → Archive |
| State Tracking | docs/specs/ | .planning/ directory | Session intelligence | Per-skill | openspec/ directory |
| Multi-runtime | Claude Code | 12+ runtimes | 7+ hosts | 6+ platforms | 24+ tools |
| Complexity | Starter-friendly | Full framework | Full framework | Moderate | Lightweight |
| Setup | Clone + run script | Install + init | Clone into skills | Install or marketplace | npm install |

### Combining with This Boilerplate

You can use these projects alongside this boilerplate:

**GSD**: Install GSD as your workflow engine and keep this boilerplate's skills for quality checks (`/review-sonar`, `/detect-secrets`, `/semgrep-scan`). GSD handles the planning and execution lifecycle; this boilerplate adds security and testing skills.

**gstack**: Install gstack into `~/.claude/skills/gstack` for its browser automation and QA capabilities. Use this boilerplate's spec-driven workflow for planning and gstack's `/qa` for browser testing.

**Superpowers**: Install Superpowers for its planning methodology and use this boilerplate's skills for the execution phase. Superpowers excels at requirements gathering; this boilerplate adds TDD, security scanning, and dependency checking.

**OpenSpec**: Use OpenSpec's `propose → apply → archive` workflow to manage specifications, and this boilerplate's `/prd-to-issues` and `/tdd` skills for implementation. OpenSpec standardizes the spec format; this boilerplate handles the build.

---

## License

MIT — see [LICENSE](LICENSE)
