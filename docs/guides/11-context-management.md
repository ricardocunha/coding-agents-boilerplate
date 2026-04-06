# Context Management

## How the Context Window Works

Claude has a context window -- a fixed amount of text it can hold at once. Everything in your conversation takes up space:
- System prompt and CLAUDE.md
- Your messages
- Claude's responses
- File contents Claude has read
- Tool inputs and outputs

When the context fills up, Claude automatically compresses older messages. Important information (like CLAUDE.md) survives compression, but details from earlier in the conversation may be lost.

## /compact

The `/compact` command manually compresses the conversation. Use it when:
- You finished one task and are starting another
- The conversation is getting long and Claude seems to forget things
- You want to free up space before a large task

What survives compaction:
- CLAUDE.md instructions (always kept)
- Recent messages
- Key decisions and context

What may be lost:
- Detailed file contents read earlier
- Intermediate exploration results
- Long tool outputs

## /context

The `/context` command shows how much of the context window is used. Check it when:
- You are in a long session
- Claude starts repeating itself or missing details
- Before starting a complex task

## Auto Memory

Claude has a memory system at `~/.claude/projects/`. It saves:
- User preferences
- Feedback you give
- Project information
- External references

Memory persists across sessions. You can ask Claude to remember things:
```
"Remember that our API uses v2 endpoints"
"Remember that I prefer functional style over classes"
```

## Tips for Long Sessions

1. **Start tasks cleanly**: Use `/compact` between major tasks
2. **Be specific**: Instead of "fix the bugs", say "fix the null check in auth.ts line 42"
3. **Reference files by path**: Claude can re-read files, but remembering context from earlier reads costs tokens
4. **Use subagents for exploration**: Heavy exploration in a subagent does not fill up your main context
5. **Start a new session when stuck**: Sometimes a fresh start is faster than fighting a full context

## When to Start a New Session

- The context is very full and Claude is confused
- You are switching to a completely different task
- Claude keeps making the same mistake despite corrections
