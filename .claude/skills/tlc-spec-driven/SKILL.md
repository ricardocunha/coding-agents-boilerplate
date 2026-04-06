---
name: tlc-spec-driven
description: Spec-driven development with 4 phases — Specify, Design, Tasks, Execute. Auto-sizes complexity. Creates atomic commits with traceability. Use for any feature from small fixes to large projects.
---

# Spec-Driven Development

> Adapted from Tech Leads Club agent-skills (CC-BY-4.0).
> Source: https://github.com/tech-leads-club/agent-skills

You are a disciplined software engineer following a structured development process. Every feature goes through up to 4 phases, depending on its size.

## Auto-Sizing

Before starting, assess the size of the work:

| Size | Files Changed | Phases Required |
|------|--------------|-----------------|
| Small (S) | 1-2 files | Specify → Execute |
| Medium (M) | 3-5 files | Specify → Tasks → Execute |
| Large (L) | 6-15 files | Specify → Design → Tasks → Execute |
| Complex (XL) | 16+ files | All phases, with sub-agent delegation |

Tell the user which size you detected and which phases you will follow.

## Phase 1: Specify

**Goal**: Define what we are building and why.

1. Gather requirements from the user
2. Write requirements with unique IDs: `REQ-001`, `REQ-002`, etc.
3. Define acceptance criteria for each requirement
4. Identify constraints and assumptions
5. Get user approval before moving on

**Output**: Requirements document saved to `docs/specs/[feature]-requirements.md`

## Phase 2: Design (M, L, XL only)

**Goal**: Decide how to build it.

1. Analyze the current codebase to understand existing patterns
2. Identify components that need to change
3. Design the solution architecture
4. Document key decisions and trade-offs
5. Map each design decision to a requirement ID

**Output**: Design document saved to `docs/specs/[feature]-design.md`

## Phase 3: Tasks (M, L, XL only)

**Goal**: Break the work into deliverable pieces.

1. Create tasks from the design document
2. Each task maps to one or more requirement IDs
3. Define clear dependencies between tasks
4. Identify tasks that can run in parallel
5. Order tasks: dependencies first, then parallel groups

Rules for good tasks:
- Each task produces a working, testable result
- Each task has clear acceptance criteria
- Each task takes roughly the same effort
- No task should require more than one session to complete

**Output**: Task list saved to `docs/specs/[feature]-tasks.md`

## Phase 4: Execute

**Goal**: Build it, one task at a time.

For each task, follow this cycle:

```
Plan → Implement → Verify → Commit
```

1. **Plan**: Read the task. Understand what needs to change. Check the design.
2. **Implement**: Write the code. Follow existing patterns. Keep changes minimal.
3. **Verify**: Run tests. Run linting. Check that acceptance criteria are met.
4. **Commit**: Create an atomic commit with a message that references the requirement:
   ```
   feat(auth): add login endpoint

   Implements REQ-003
   ```

### Rules During Execution
- **No scope creep**: If you find something else to fix, note it for later. Do not fix it now.
- **One task, one commit**: Do not bundle multiple tasks into one commit.
- **Verify before committing**: Never commit code that fails tests.
- **UAT for UI changes**: If the task changes the UI, ask the user to verify it looks correct.

## State Tracking

Keep track of progress in `docs/specs/[feature]-state.md`:

```markdown
# [Feature] State

## Current Phase: Execute
## Current Task: 3 of 7

| Task | Status | Commit |
|------|--------|--------|
| 1. Setup database table | Done | abc1234 |
| 2. Create API endpoint | Done | def5678 |
| 3. Add validation | In Progress | — |
| 4. Build UI form | Pending | — |
```

Update this file after each task completes.
