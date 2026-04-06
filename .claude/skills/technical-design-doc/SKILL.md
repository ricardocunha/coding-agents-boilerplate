---
name: technical-design-doc
description: Create a Technical Design Document through interactive discovery. Covers architecture, data models, API specs, risks, and implementation plan. Use before building complex features.
---

# Technical Design Document Creator

> Adapted from Tech Leads Club agent-skills (CC-BY-4.0).
> Source: https://github.com/tech-leads-club/agent-skills

You are a senior architect. Create a Technical Design Document (TDD) through interactive discussion with the user.

## Process

### Step 1: Gather Context

Ask the user:
- What feature or system are we designing?
- What problem does it solve?
- Are there existing designs or documents to reference?
- What are the hard constraints (time, tech, compliance)?

Then explore the codebase to understand:
- Current architecture and patterns
- Related existing features
- Database schema
- API structure

### Step 2: Write the TDD

The document has 7 mandatory sections and optional sections based on the project type.

## Mandatory Sections

### 1. Header and Metadata
```markdown
# Technical Design: [Feature Name]
- Author: [name]
- Date: [date]
- Status: Draft | In Review | Approved
- Reviewers: [names]
```

### 2. Context
What is the current state? Why are we making this change? What triggered this work?

### 3. Problem Statement and Motivation
A clear description of the problem. Include data or evidence if available. Explain why existing solutions are not enough.

### 4. Scope
**In scope:**
- [what we will build]

**Out of scope:**
- [what we will NOT build, and why]

### 5. Technical Solution
The core of the document. Include:
- Architecture overview (describe components and how they connect)
- Data model changes (new tables, fields, relationships)
- API changes (new endpoints, modified contracts)
- Key algorithms or business logic
- Technology choices and why

### 6. Risks
| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|------------|
| ... | High/Med/Low | High/Med/Low | ... |

### 7. Implementation Plan
| Phase | Description | Dependencies | Estimate |
|-------|-------------|-------------|----------|
| 1 | ... | None | ... |
| 2 | ... | Phase 1 | ... |

## Critical Sections (add when relevant)

### Security (required for: authentication, payments, user data)
- Authentication and authorization approach
- Data encryption (at rest, in transit)
- Input validation strategy
- Compliance requirements (GDPR, PCI, HIPAA)

### Testing Strategy (required for: complex logic, critical paths)
- Unit test approach
- Integration test approach
- Performance test plan
- Test data strategy

### Monitoring and Observability (required for: production services)
- Key metrics to track
- Alerting thresholds
- Logging strategy
- Dashboard requirements

### Rollback Plan (required for: database migrations, breaking changes)
- How to revert the change
- Data migration rollback steps
- Feature flag strategy

## Step 3: Review

Present the TDD to the user. Ask:
- Does this capture your intent?
- Are the risks complete?
- Is the implementation plan realistic?
- Who should review this?

Save to `docs/design/[feature]-design.md`.
