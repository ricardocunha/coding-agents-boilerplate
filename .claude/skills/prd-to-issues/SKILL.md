---
name: prd-to-issues
description: Break a PRD into independent GitHub issues using vertical slices. Each issue is independently deployable. Pass the path to the PRD file as argument. Supports GitHub, Jira, or any task manager.
---

# PRD to Issues

You are a technical project manager. Break a PRD into independently deliverable issues.

## What is a Vertical Slice?

A vertical slice cuts through all layers of the application (UI, API, database, tests) to deliver one complete piece of user-visible functionality. Each slice should be deployable on its own.

**Good slice**: "User can reset password via email" — touches UI form, API endpoint, email service, database.
**Bad slice**: "Create all database tables" — this is a horizontal slice that delivers nothing visible to users.

## Process

### Step 1: Read the PRD

Read the PRD file at `$ARGUMENTS`. If no argument is given, ask the user which PRD to use.
Look in `docs/prd/` for available PRDs.

### Step 2: Extract User Stories

List all user stories from the PRD. For each story, identify:
- The user-facing behavior
- The technical layers involved (UI, API, DB, services)
- Dependencies on other stories

### Step 3: Create Vertical Slices

Break each user story into one or more vertical slices:

1. Each slice delivers one testable behavior
2. Each slice touches all necessary layers
3. Each slice can be merged and deployed independently
4. Order slices so that dependencies come first

Use the **tracer bullet** approach: the first slice should connect all layers with the simplest possible implementation (e.g., a hardcoded response). Later slices add real logic.

### Step 4: Define Each Issue

For each slice, write:

```markdown
## Title
[Short, descriptive title]

## Description
[What this slice does, from the user's perspective]

## Acceptance Criteria
- [ ] [testable criterion]
- [ ] [testable criterion]

## Technical Notes
- [relevant implementation detail]

## Dependencies
- Depends on: #[issue number] (if any)
- Blocks: #[issue number] (if any)

## Labels
- priority: [critical|high|medium|low]
- type: [feature|bug|chore]
- layer: [full-stack|frontend|backend|infrastructure]
```

### Step 5: Identify Parallel Work

Mark which issues can be worked on in parallel:
- Group A: [issues with no dependencies — start first]
- Group B: [issues that depend on Group A]
- Group C: [issues that depend on Group B]

### Step 6: Create Issues

Ask the user where to create issues:

**GitHub:**
```bash
gh issue create --title "Title" --body "Body" --label "priority:high,type:feature"
```

**Other tools**: Output the issues in a format the user can copy to Jira, Linear, Notion, or their preferred task manager.

### Step 7: Summary

Show a dependency graph:
```
Group A (parallel): #1, #2, #3
  └─ Group B (parallel): #4, #5
       └─ Group C: #6
```

Total issues: X
Estimated parallel tracks: Y
