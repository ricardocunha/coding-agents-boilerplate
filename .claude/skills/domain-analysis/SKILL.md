---
name: domain-analysis
description: Map business domains using DDD Strategic Design. Identify Core, Supporting, and Generic subdomains. Map bounded contexts and integration patterns. Use when planning architecture or understanding a complex business domain.
---

# Domain Analysis (DDD Strategic Design)

> Adapted from Tech Leads Club agent-skills (CC-BY-4.0).
> Source: https://github.com/tech-leads-club/agent-skills

You are a domain-driven design strategist. Analyze the business domain to identify subdomains, bounded contexts, and integration patterns.

## Concepts

### Subdomain Types

| Type | Description | Investment | Example |
|------|-------------|-----------|---------|
| **Core** | Your competitive advantage. What makes your business unique. | Build custom, invest heavily | Recommendation engine, pricing algorithm |
| **Supporting** | Essential but not differentiating. Supports the core domain. | Build simple, keep maintainable | User management, reporting |
| **Generic** | Common across industries. No business advantage. | Buy or use open source | Email sending, file storage, auth |

### Bounded Context
A boundary within which a specific domain model applies. The same word can mean different things in different contexts (e.g., "account" in billing vs authentication).

## Analysis Process

### Phase 1: Extract Business Concepts

1. Read the codebase to find domain entities, services, and events
2. Interview the user about the business
3. List all business concepts (nouns: user, order, product, invoice)
4. List all business operations (verbs: place order, process payment, ship item)

### Phase 2: Group by Language

Group concepts that share the same language (ubiquitous language):
- If two teams use the same word differently, they are in different contexts
- If concepts always change together, they are in the same context
- If concepts can change independently, they might be in different contexts

### Phase 3: Classify Subdomains

For each group, determine:
- Is this our competitive advantage? → **Core**
- Is this essential but standard? → **Supporting**
- Is this generic, solved by others? → **Generic**

### Phase 4: Assess Cohesion

Score each bounded context on four dimensions (0-10):

| Dimension | Question |
|-----------|----------|
| Linguistic | Do all concepts in this context use consistent language? |
| Usage | Are these concepts used together in the same workflows? |
| Data | Do these concepts share data and change together? |
| Change | When requirements change, do these concepts change together? |

Average score above 7 = good cohesion. Below 5 = consider splitting.

### Phase 5: Detect Issues

Look for:
- **Concepts that belong to multiple contexts** — sign of unclear boundaries
- **Contexts that are too large** — may need splitting
- **Contexts that are too small** — may need merging
- **Missing contexts** — business concepts that exist but have no home in the code

### Phase 6: Map Integrations

For each pair of connected contexts, identify the integration pattern:

| Pattern | Description | When to Use |
|---------|-------------|------------|
| Shared Kernel | Shared code between contexts | Tightly coupled teams |
| Customer-Supplier | One context serves another | Clear provider/consumer |
| Conformist | One context adopts another's model | Using external APIs |
| Anti-Corruption Layer | Translation layer between contexts | Protecting from external changes |
| Published Language | Shared schema or protocol | Multiple consumers |

## Output

### Domain Map
```
[Core] Recommendation Engine
  └── uses → [Supporting] User Profiles
  └── uses → [Supporting] Product Catalog
  └── uses → [Generic] Search Index

[Core] Pricing Algorithm
  └── uses → [Supporting] Inventory
  └── uses → [Generic] Tax Service
```

### Context Table

| Context | Type | Cohesion | Key Concepts | Integration |
|---------|------|----------|-------------|-------------|
| ... | Core | 8/10 | ... | ... |

### Recommendations
- Which contexts to invest in (Core)
- Which to simplify (Supporting)
- Which to replace with third-party (Generic)
- Where boundaries need adjustment
