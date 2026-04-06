# Subagents

## What are Subagents?

Subagents are specialized Claude instances that handle specific tasks. When Claude delegates work to a subagent, the subagent runs in its own context window with its own set of tools.

This is useful for:
- **Heavy exploration**: A subagent can read hundreds of files without filling up your main context
- **Parallel work**: Multiple subagents can work on different tasks at the same time
- **Specialized expertise**: Each subagent can have different tools and permissions

## Built-in Subagent Types

Claude Code comes with these built-in subagent types:

| Type | Purpose | Tools |
|------|---------|-------|
| `Explore` | Fast codebase exploration | Read, Grep, Glob (read-only) |
| `Plan` | Design implementation plans | Read, Grep, Glob (read-only) |
| `general-purpose` | Any task | All tools |

## Custom Subagents in This Boilerplate

We include three custom subagents in `.claude/agents/`:

### researcher
- **Purpose**: Deep codebase analysis
- **Model**: Sonnet (faster, cheaper)
- **Tools**: Read-only -- cannot modify files
- **Use when**: You need to understand how something works before changing it

### implementer
- **Purpose**: Write code following TDD
- **Tools**: Full access -- can read, write, edit, run commands
- **Use when**: You have a clear task and want clean, tested code

### reviewer
- **Purpose**: Code review for quality and security
- **Model**: Sonnet (faster, cheaper)
- **Tools**: Read-only -- cannot modify files
- **Use when**: After implementing changes, before committing

## How to Use Subagents

Ask Claude to delegate:
```
"Use the researcher agent to explore how authentication works in this project"
"Launch an implementer agent to build the login endpoint"
"Ask the reviewer agent to check my changes"
```

Or Claude will delegate automatically when the task matches a subagent's description.

## Creating Custom Subagents

Create a markdown file in `.claude/agents/`:

```markdown
---
name: my-agent
description: What this agent does and when to use it.
model: sonnet
tools: Read, Grep, Glob, Bash
permissionMode: bypassPermissions
---

You are a [role]. Your job is to [task].

## Rules
- [rule 1]
- [rule 2]

## Process
1. [step 1]
2. [step 2]
```

### Frontmatter Fields

| Field | Description |
|-------|-------------|
| `name` | Agent name |
| `description` | When to use this agent (Claude reads this to decide) |
| `model` | Which model to use: `sonnet`, `opus`, `haiku`, `inherit` |
| `tools` | Comma-separated list of allowed tools |
| `permissionMode` | `bypassPermissions` for read-only agents |
| `skills` | Skills available to this agent |

## Isolation with Worktrees

Subagents can run in isolated git worktrees:
- The agent gets a copy of the repository
- Changes do not affect your working directory
- If the agent succeeds, you can merge the changes
- If the agent fails, the worktree is cleaned up

This is great for experimental or risky tasks.

## Tips

- Use Sonnet model for read-only agents (faster and cheaper)
- Use the inherited model for agents that write code (better quality)
- Give read-only agents `bypassPermissions` to avoid approval prompts
- Keep agent prompts focused -- a specialist is better than a generalist
