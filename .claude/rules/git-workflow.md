# Git Workflow Rules

## Commits
- Use conventional commits: `feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`
- Keep the first line under 72 characters
- One logical change per commit
- Always run tests before committing
- Never commit secrets, tokens, or API keys

## Branches
- Feature branches: `feat/short-description`
- Bug fixes: `fix/short-description`
- Chores: `chore/short-description`
- Always branch from `main` (or your default branch)

## Pull Requests
- Keep PRs small: under 400 lines of changes when possible
- Write a clear title and description
- Link related issues
- Request review from at least one team member

## What NOT to Do
- Never force push to `main`
- Never commit `.env` files or secrets
- Never use `git add .` without checking `git status` first
- Never amend a commit that has been pushed
