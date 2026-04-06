# Project Instructions

## Overview
<!-- Replace with your project description -->
This is a Claude Code boilerplate. Customize CLAUDE.md, settings, and skills for your project.

## Stack
<!-- Replace with your actual stack -->
- Language: TypeScript / Python / (your choice)
- Framework: (your framework)
- Database: (your database)
- Testing: (your test runner)

## Commands
<!-- Replace with your actual commands -->
- Dev: `npm run dev`
- Build: `npm run build`
- Test: `npm test`
- Lint: `npm run lint`
- Type check: `npm run type-check`

## Verification Checklist
After every change, run in this order:
1. Type check passes
2. Tests pass
3. Lint passes
4. Build succeeds

## Workflow
- Use plan mode (Shift+Tab x2) before any task with 3+ steps
- Use `/interview-me` before designing a feature
- Use `/write-a-prd` to create requirements
- Use `/tlc-spec-driven` for the full specify-design-tasks-execute cycle
- Use `/tdd` when writing new features or fixing bugs
- Commit after each completed task, not after many changes at once

## Rules
- NEVER commit secrets, API keys, or tokens
- NEVER use `any` type — use `unknown` if the type is not clear
- IMPORTANT: Run tests before committing. Do not skip this step
- Prefer editing existing files over creating new ones
- Keep functions small and focused on one task
- Use early returns instead of deep nesting
- If something goes wrong, stop and re-plan. Do not keep pushing

## Self-Improvement
If I correct you, suggest an update to this file so the mistake does not happen again.

## References
- See `docs/guides/` for detailed documentation
- See `.claude/rules/` for code style, git, and testing rules
- See `.claude/skills/` for available skills (run `/help` to list them)
