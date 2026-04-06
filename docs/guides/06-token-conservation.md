# Token Conservation

## Why It Matters

Claude has a context window. That is a limit on how much text it can hold in one conversation. When the context fills up, older messages get compressed or removed. Conserving tokens means you can work longer and more effectively in a single session.

## Strategy 1: Read Docs Before Generating

Instead of generating code from memory, read the actual documentation or existing code first. This produces more accurate results with fewer corrections.

```
Bad:  "Write a function that uses the Stripe API to create a customer"
Good: "Read src/services/stripe.ts first, then add a createCustomer function
       following the same patterns"
```

The second approach uses fewer tokens overall because it gets the answer right the first time.

## Strategy 2: Keep CLAUDE.md Short

Your CLAUDE.md is loaded into every conversation. Every line costs tokens.

- Keep it under 80 lines.
- Put detailed rules in `.claude/rules/` (loaded only when relevant).
- Put guides in `docs/guides/` (loaded only when referenced).
- Use `@file` references to include specific documents only when needed.

## Strategy 3: Use /compact

When your conversation gets long, type `/compact`. This compresses the conversation history while keeping the important context. Use it:

- After finishing a task and starting a new one.
- When you notice Claude repeating itself or forgetting earlier context.
- Before starting a large new task in the same session.

## Strategy 4: Delegate to Subagents

Subagents run in their own context window. When Claude delegates a task to a subagent, the subagent's exploration does not fill up the main context.

```
"Use a researcher subagent to explore the auth module, then summarize the findings"
```

The subagent reads many files but only the summary comes back to the main conversation.

## Strategy 5: Progressive Disclosure

Do not dump all documentation into the context at once. Load it progressively:

1. Start with CLAUDE.md (always loaded, keep it brief).
2. Reference specific files when needed: `@docs/guides/08-hooks.md`
3. Let Claude read files on demand rather than pre-loading everything.

## Strategy 6: Conditional Rules

Use the `paths` frontmatter in rule files to load rules only when working in specific directories:

```markdown
---
paths:
  - src/frontend/**
---
# Frontend Rules
(these rules load only when working on frontend files)
```

This keeps backend rules out of the context when you are working on the frontend.

## Strategy 7: Start Fresh When Stuck

If the conversation is long and Claude is struggling, start a new session. Claude will re-read CLAUDE.md and start with a clean context. A fresh start often solves problems faster than continuing a long thread.

## Quick Reference

| Technique | Token Savings | When to Use |
|-----------|--------------|-------------|
| Short CLAUDE.md | Medium | Always |
| /compact | High | After task completion |
| Subagents | High | Heavy exploration tasks |
| Progressive disclosure | Medium | Large documentation |
| Conditional rules | Low | Multi-domain projects |
| New session | Maximum | When stuck or confused |
| Read before generating | Medium | Every code generation task |

## Signs You Need to Conserve

- Claude forgets something you said earlier in the conversation.
- Claude repeats itself or gives inconsistent answers.
- Claude starts producing lower-quality output.
- You have been in the same session for over an hour of active work.

When you see these signs, use `/compact` or start a new session.
