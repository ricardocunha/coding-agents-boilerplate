# Plan Mode

## What is Plan Mode?

Plan mode is a read-only exploration mode. When active, Claude can read files, search code, and think about solutions. It cannot make any changes. No file edits. No commands that modify things.

Use plan mode to think before you act. It prevents wasted effort by making sure you and Claude agree on the approach before writing code.

## When to Use Plan Mode

**Use plan mode when:**
- A task has 3 or more steps
- You are not sure which approach to take
- The task touches many files
- You need to understand unfamiliar code first
- You want Claude to explore options before committing to one

**Skip plan mode when:**
- Fixing a typo
- Making a one-line change
- The instructions are very specific and clear

## How to Activate

There are three ways:

1. **Keyboard shortcut**: Press `Shift+Tab` twice in the Claude Code CLI.
2. **Type it**: Write "enter plan mode" or "let's plan this first."
3. **The skill does it**: Some skills (like `/tlc-spec-driven`) enter plan mode automatically for the planning phase.

## What Happens in Plan Mode

1. Claude reads your request.
2. Claude explores the codebase. It reads files, searches patterns, and traces dependencies.
3. Claude writes a plan.
4. Claude presents the plan to you.
5. You approve, modify, or reject the plan.
6. Claude exits plan mode and starts implementing.

## The Plan File

Claude saves plans to `~/.claude/plans/`. Each plan includes:

- **Context**: Why this change is needed.
- **Approach**: What will be done.
- **Files to modify**: Which files will change and how.
- **Verification**: How to test the changes.

## Good Plan Requests

```
"Plan how to add user authentication to this app."

"Enter plan mode. I want to refactor the database layer to use connection pooling.
Explore the current setup first."

"Plan the migration from REST to GraphQL for the user endpoints."
```

## Reviewing a Plan

When Claude presents a plan, you have three options:

- **Approve**: Say "looks good, proceed" and Claude will start implementing.
- **Modify**: Say "change step 3 to use X instead" and Claude will revise the plan.
- **Reject**: Say "no, let's take a different approach" and explain what you want.

Do not feel pressured to approve. A few minutes of plan revision saves hours of rework.

## Tips

- You can use plan mode to learn about a codebase without making any changes.
- If you disagree with the plan, say so. Claude will revise it.
- Plans are saved to disk, so you can reference them later.
- Combine with `/interview-me` for thorough requirement analysis before planning.
- For large tasks, ask Claude to break the plan into phases you can review one at a time.
