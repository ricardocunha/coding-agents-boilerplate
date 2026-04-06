# Getting Started

## What is This?

This is a boilerplate project for Claude Code. It gives you a ready-to-use setup with skills, subagents, hooks, and documentation templates. Clone it, customize it, and start building.

## Quick Start (5 Minutes)

### Step 1: Clone and Setup

```bash
git clone <your-repo-url> my-project
cd my-project
bash scripts/setup.sh
```

The setup script will:
- Check that git, gh, and node are installed
- Create your local config files from templates
- Create working directories

### Step 2: Customize

Edit these files for your project:

| File | What to Change |
|------|---------------|
| `CLAUDE.md` | Project name, stack, commands |
| `CLAUDE.local.md` | Your personal preferences |
| `.mcp.json` | Your MCP server connections |
| `.claude/settings.local.json` | Your local permissions |

### Step 3: Start Claude Code

Open your terminal in the project directory and run Claude Code. Try these first:

- `/interview-me` -- stress-test an idea
- `/write-a-prd` -- create requirements for a feature
- `/tlc-spec-driven` -- run the full development workflow

## Project Structure

```
.
├── CLAUDE.md                  # Main instructions for Claude
├── CLAUDE.local.md            # Your personal instructions (gitignored)
├── .claude/
│   ├── settings.json          # Team permissions (committed)
│   ├── settings.local.json    # Your permissions (gitignored)
│   └── rules/                 # Conditional rules loaded by context
├── .mcp.json                  # MCP server connections (gitignored)
├── docs/
│   ├── guides/                # These guide files
│   └── templates/             # Templates for PRDs, specs, etc.
├── scripts/
│   └── setup.sh               # Project setup script
└── src/                       # Your application code
```

## Key Concepts

- **Skills**: Slash commands like `/interview-me` that trigger specific workflows.
- **Subagents**: Specialized agents that Claude delegates tasks to.
- **Hooks**: Scripts that run before or after Claude performs certain actions.
- **Plan mode**: A read-only mode where Claude explores and plans before making changes.
- **Checkpoints**: Automatic git snapshots that let you rewind changes.

## What to Read Next

- New to permissions? Read `02-permissions.md`
- Want to understand plan mode? Read `03-plan-mode.md`
- Need to configure MCP servers? Read `07-mcp-configuration.md`
- Ready to build a feature? Read about the spec-driven workflow in your skills docs

## Common First Tasks

1. **Set up permissions**: Allow your test and lint commands so Claude does not ask every time.
2. **Connect MCP servers**: Add GitHub, Jira, or other tools Claude should access.
3. **Edit CLAUDE.md**: Describe your project, your stack, and your conventions.
4. **Try a skill**: Run `/interview-me` with a feature idea to see the workflow in action.

## Getting Help

- Type `/help` in Claude Code to see available commands.
- Ask Claude "What skills are available?" to list all slash commands.
- Check the other guides in this directory for detailed topics.
