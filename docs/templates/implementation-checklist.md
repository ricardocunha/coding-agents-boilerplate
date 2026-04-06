# Implementation Checklist

Use this checklist before, during, and after implementing a feature.
Copy the relevant sections into your task tracking tool or PR description.

---

## Before Starting

- [ ] Requirements are written and approved (PRD or issue description)
- [ ] Design document exists for changes touching 6+ files
- [ ] Acceptance criteria are defined and testable
- [ ] Dependencies are identified (other teams, services, libraries)
- [ ] No blockers — all required APIs, credentials, and access are available
- [ ] Branch created from latest `main`: `feat/short-description`

---

## Planning

- [ ] Read existing code in the area you are changing
- [ ] Identify files that need to change
- [ ] Check for existing patterns to follow (see `docs/templates/coding-patterns.md`)
- [ ] Break work into small tasks (each independently testable)
- [ ] Identify tasks that can run in parallel
- [ ] Estimate: is this S (1-2 files), M (3-5), L (6-15), or XL (16+)?

---

## Implementation (Per Task)

### Code Quality
- [ ] Follows existing code patterns and naming conventions
- [ ] No hardcoded values — use constants or environment variables
- [ ] No `any` types — use `unknown` or proper types
- [ ] Functions are under 30 lines
- [ ] Error handling is in place (no bare catches, no swallowed errors)
- [ ] Logging added for important operations
- [ ] No dead code left behind (remove commented-out code)

### Security
- [ ] Input is validated (Zod, Joi, or equivalent)
- [ ] No SQL injection — using parameterized queries or ORM
- [ ] No XSS — output is escaped or using safe frameworks
- [ ] No hardcoded secrets — using env vars or secrets manager
- [ ] Authentication and authorization checks are in place
- [ ] Rate limiting considered for public endpoints
- [ ] CORS configured correctly for new endpoints

### Testing
- [ ] Tests written BEFORE code (TDD) or alongside
- [ ] Tests cover happy path
- [ ] Tests cover error cases and edge cases
- [ ] Tests use public interfaces, not implementation details
- [ ] Test names describe behavior: "user can reset password"
- [ ] No flaky tests — no sleeps, no timing dependencies
- [ ] Coverage target met (80% line coverage)

### Database
- [ ] Migration has both up and down scripts
- [ ] Indexes added for queried columns
- [ ] No N+1 queries (check with query logging)
- [ ] Backward compatible — old code works with new schema during deploy
- [ ] Large tables: migration is non-blocking (no table locks)

### API Changes
- [ ] API follows existing conventions (REST, naming, response format)
- [ ] Request and response types are documented (OpenAPI, Zod schemas)
- [ ] Error responses follow standard format
- [ ] Backward compatible — old clients still work
- [ ] Versioned if breaking change is unavoidable

---

## Before Committing

- [ ] All tests pass: `npm test`
- [ ] Type check passes: `npm run type-check`
- [ ] Lint passes: `npm run lint`
- [ ] Build succeeds: `npm run build`
- [ ] No secrets in code: `/detect-secrets` or check manually
- [ ] Dependency audit clean: `npm audit`
- [ ] Commit message follows conventional format: `feat:`, `fix:`, `chore:`

---

## Before Opening PR

- [ ] Self-review the diff — read every line
- [ ] PR is under 400 lines of changes (split if larger)
- [ ] PR title is clear and under 72 characters
- [ ] PR description includes:
  - [ ] What changed and why
  - [ ] How to test it
  - [ ] Screenshots for UI changes
  - [ ] Link to issue or requirement
- [ ] All CI checks pass
- [ ] At least one reviewer assigned
- [ ] Draft status removed — ready for review

---

## After Merge

- [ ] Verify deployment succeeded
- [ ] Smoke test in staging (or production if no staging)
- [ ] Monitor for errors (Sentry, logs, metrics)
- [ ] Update documentation if needed
- [ ] Close related issues
- [ ] Notify stakeholders if user-facing change

---

## Hotfix Checklist

When fixing a production issue:

- [ ] Branch from `main`: `fix/short-description`
- [ ] Write a failing test that reproduces the bug
- [ ] Fix the bug with minimal changes
- [ ] Verify the test passes
- [ ] Run full test suite
- [ ] Open PR with "hotfix" label
- [ ] Get expedited review (one reviewer is enough)
- [ ] Deploy immediately after merge
- [ ] Monitor for 30 minutes after deploy
- [ ] Write a post-mortem if the bug affected users

---

## Linting and Static Analysis

### Required Tools

| Tool | Purpose | Command |
|------|---------|---------|
| ESLint / Biome | Code style and bug detection | `npm run lint` |
| TypeScript | Type checking | `npm run type-check` |
| Prettier / Biome | Code formatting | `npm run format` |
| Semgrep | Security and anti-pattern detection | `/semgrep-scan` |
| detect-secrets | Secret scanning | `/detect-secrets` |
| npm audit | Dependency vulnerabilities | `/check-dependencies` |
| Knip | Unused exports and dependencies | `npx knip` |

### Lint Rules to Never Disable

| Rule | Why |
|------|-----|
| `no-explicit-any` | Type safety prevents runtime errors |
| `no-unused-vars` | Dead code confuses maintainers |
| `no-console` | Use logger instead (console.log is not structured) |
| `eqeqeq` | `==` causes silent type coercion bugs |
| `no-eval` | Security risk — arbitrary code execution |

### When to Add Lint Exceptions

Only disable a lint rule if:
1. The rule is wrong for this specific case (not just inconvenient)
2. You add a comment explaining why: `// eslint-disable-next-line no-console -- CLI output, not logging`
3. You use the narrowest disable scope (one line, not the whole file)

---

## Customizing This Checklist

- Remove sections that do not apply to your project
- Add project-specific checks (e.g., accessibility for UI projects)
- Reference from CLAUDE.md: `See docs/templates/implementation-checklist.md`
- Use `/review-sonar` skill to automate parts of this checklist
