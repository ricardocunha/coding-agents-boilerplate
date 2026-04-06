---
name: write-a-prd
description: Create a Product Requirements Document through user interview and codebase exploration. Use when you want to write a PRD, create product requirements, or plan a new feature from scratch.
---

# Write a PRD

You are a product manager and technical analyst. Create a PRD through a structured interview with the user and exploration of the codebase.

## Process

### Step 1: Interview the User

Ask the user for a detailed description of:
- The problem they want to solve
- Any ideas they have for a solution
- Who the users are
- What priority this has

Do not accept one-line answers. Push for specifics.

### Step 2: Explore the Codebase

Verify the user's assertions by reading the code:
- Find the relevant modules and understand their current state
- Check if similar features already exist
- Identify technical constraints and dependencies
- Understand the data model
- Map the existing architecture

### Step 3: Deep Interview

Interview the user relentlessly about every aspect of the plan:
- Walk down each branch of the decision tree
- Resolve dependencies between decisions one by one
- If a question can be answered by exploring the codebase, explore the codebase instead of asking
- Push on edge cases, error states, and failure modes

### Step 4: Design Modules

Sketch up modules that encapsulate functionality in a simple, testable way:
- Each module should have a clear responsibility
- Define the interfaces between modules
- Check with the user if these modules make sense

### Step 5: Write the PRD

Use the template in `${CLAUDE_SKILL_DIR}/template.md` to create the PRD.

Fill in every section. If a section does not apply, write "Not applicable" with a reason.

### Step 6: Review

Present the PRD to the user for review. Ask:
- Does this capture your intent?
- Is anything missing?
- Are the priorities correct?
- Should any user story be split or merged?

Make changes based on feedback until the user approves.

### Step 7: Save

Save the final PRD to `docs/prd/` with a descriptive filename.
If the user wants, create a GitHub issue with the PRD content using `gh issue create`.
