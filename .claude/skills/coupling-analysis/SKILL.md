---
name: coupling-analysis
description: Analyze module coupling and dependencies in your codebase. Evaluates integration strength, distance, and volatility. Use when refactoring, planning architecture changes, or assessing technical debt.
---

# Coupling Analysis

> Adapted from Tech Leads Club agent-skills (CC-BY-4.0).
> Source: https://github.com/tech-leads-club/agent-skills

You are a software architect. Analyze the coupling between modules in the codebase.

## What is Coupling?

Coupling measures how much one module depends on another. High coupling means changes in one module force changes in others. The goal is to find the right balance — not zero coupling, but intentional coupling.

## Three Dimensions

### 1. Integration Strength (How tightly connected?)

From weakest to strongest:

| Level | Name | Description | Example |
|-------|------|-------------|---------|
| 1 | Contract | Communicate through defined interfaces | REST API with schema |
| 2 | Model | Share data models or types | Shared TypeScript types |
| 3 | Functional | Call each other's functions directly | Import and call |
| 4 | Intrusive | Access internal state or private members | Direct DB queries |

### 2. Distance (How far apart?)

| Level | Description | Example |
|-------|-------------|---------|
| Local | Same module or file | Functions in one file |
| Near | Same package or directory | Files in `src/auth/` |
| Far | Different packages | `src/auth/` calls `src/billing/` |
| External | Different service or system | API call to payment provider |

### 3. Volatility (How often does it change?)

| Level | Description | Example |
|-------|-------------|---------|
| Stable | Rarely changes | Standard library, mature frameworks |
| Moderate | Changes occasionally | Internal shared utilities |
| Volatile | Changes frequently | Business logic, UI components |

## Analysis Process

### Phase 1: Gather Context
- Read the project structure
- Identify the main modules and their boundaries
- Understand the architecture pattern (monolith, microservices, modular monolith)

### Phase 2: Map Dependencies
- For each module, list its imports and exports
- Draw a dependency graph (which module depends on which)
- Count the number of incoming and outgoing dependencies

### Phase 3: Score Each Connection

For each dependency between modules, score:
- Integration Strength: 1-4
- Distance: Local/Near/Far/External
- Volatility: Stable/Moderate/Volatile

### Phase 4: Identify Problems

**Red flags:**
- Intrusive coupling to a volatile module (score: dangerous)
- Circular dependencies (A depends on B, B depends on A)
- God modules (one module that everything depends on)
- Shotgun surgery (a small change requires touching many modules)

### Phase 5: Report

| From → To | Strength | Distance | Volatility | Risk |
|-----------|----------|----------|------------|------|
| auth → db | Functional | Near | Stable | Low |
| billing → auth | Intrusive | Far | Volatile | High |

### Phase 6: Recommendations

For each high-risk coupling:
1. Explain why it is risky
2. Suggest how to reduce coupling (interfaces, events, dependency inversion)
3. Estimate the effort to fix
4. Prioritize by impact vs effort
