# Spec-Driven Development Workflow

## Overview

Spec-driven development is a structured way to build features. Instead of jumping into code, you follow four phases that ensure clarity, alignment, and quality.

```
Phase 1: Specify -> Phase 2: Design -> Phase 3: Tasks -> Phase 4: Execute
```

Not every feature needs all four phases. Small changes skip Design and Tasks. The `/tlc-spec-driven` skill auto-detects the right level.

## Size Detection

| Size | Files Changed | Phases |
|------|--------------|--------|
| Small | 1-2 | Specify -> Execute |
| Medium | 3-5 | Specify -> Tasks -> Execute |
| Large | 6-15 | Specify -> Design -> Tasks -> Execute |
| Complex | 16+ | All phases + subagent delegation |

## Phase 1: Specify

**Goal**: Define what we are building and why.

1. Use `/interview-me` to explore the problem with tough questions
2. Use `/write-a-prd` to create a structured requirements document
3. Assign IDs to each requirement: REQ-001, REQ-002, etc.
4. Define acceptance criteria for each requirement
5. Get user approval before moving on

**Output**: `docs/specs/[feature]-requirements.md`

**Skills to use**: `/interview-me`, `/write-a-prd`

## Phase 2: Design

**Goal**: Decide how to build it.

1. Analyze the codebase to understand current architecture
2. Use `/technical-design-doc` to create a design document
3. Use `/coupling-analysis` to check how the change affects dependencies
4. Use `/domain-analysis` if the feature touches business domain boundaries
5. Map each design decision to a requirement ID
6. Get user approval on the design

**Output**: `docs/specs/[feature]-design.md`

**Skills to use**: `/technical-design-doc`, `/coupling-analysis`, `/domain-analysis`

## Phase 3: Tasks

**Goal**: Break the work into small, deliverable pieces.

1. Use `/prd-to-issues` to create vertical slices from the requirements
2. Each task maps to requirement IDs
3. Define clear dependencies between tasks
4. Identify tasks that can run in parallel
5. Order: dependencies first, then parallel groups

**Rules for good tasks**:
- Each task delivers a working, testable result
- Each task can be merged independently
- No task takes more than one session
- Clear acceptance criteria per task

**Output**: `docs/specs/[feature]-tasks.md` or GitHub issues

**Skills to use**: `/prd-to-issues`

## Phase 4: Execute

**Goal**: Build it, one task at a time.

For each task, follow this cycle:

```
Plan -> Implement -> Verify -> Commit
```

### Plan
Read the task. Check the design. Understand what needs to change.

### Implement
Use `/tdd` for test-driven development:
- Write a failing test (RED)
- Write minimum code to pass (GREEN)
- Clean up without changing behavior (REFACTOR)

### Verify
- Run all tests
- Run linting
- Check that acceptance criteria are met
- For UI changes: ask the user to verify (UAT)

### Commit
One atomic commit per task:
```
feat(auth): add login endpoint

Implements REQ-003
```

### Rules During Execution
- **No scope creep**: Found something else to fix? Note it for later. Do not fix it now.
- **One task, one commit**: Do not bundle multiple tasks.
- **Verify before committing**: Never commit code that fails tests.
- **UAT for UI**: If the task changes UI, show it to the user before committing.

## Parallel Execution

When tasks have no dependencies, run them in parallel:
- Use separate subagents for each task
- Use git worktrees for isolation
- Merge results when both tasks complete

## Example Flow

```
1. /interview-me     -> understand the feature deeply
2. /write-a-prd      -> create structured requirements
3. /tlc-spec-driven  -> auto-detect size, run appropriate phases
4. /tdd              -> implement each task with tests
5. /review-sonar     -> check quality before PR
6. /gh-address-comments -> handle review feedback
```

## State Tracking

Progress is tracked in `docs/specs/[feature]-state.md`:

| Task | Status | Commit | Requirements |
|------|--------|--------|-------------|
| 1 | Done | abc123 | REQ-001 |
| 2 | In Progress | -- | REQ-002, REQ-003 |
| 3 | Pending | -- | REQ-004 |
