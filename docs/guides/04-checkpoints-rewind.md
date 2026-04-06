# Checkpoints and Rewind

## What are Checkpoints?

Claude Code automatically creates git checkpoints before making changes to your code. A checkpoint is a lightweight git commit that saves the current state. If something goes wrong, you can rewind to the checkpoint.

Think of it as an "undo" for AI-generated code.

## How Checkpoints Work

1. Before Claude modifies any files, it creates a checkpoint.
2. The checkpoint is a real git commit, but it is not pushed to remote.
3. You can see checkpoints in your git history.
4. You can rewind to any checkpoint at any time.

## How to Rewind

When Claude makes a change you do not want:

1. **Immediate undo**: Press `Ctrl+Z` or type "undo that." This reverts the last tool call.
2. **Rewind to checkpoint**: Type "rewind to before [description]." Claude will find the right checkpoint.
3. **Manual rewind**: Use `git log` to find the checkpoint commit, then `git reset --soft [hash]`.

## Practical Examples

**Undo the last change:**
```
You: undo that
Claude: Reverted the last change. Files restored to previous state.
```

**Rewind to a specific point:**
```
You: rewind to before the database refactor
Claude: Found checkpoint from 10 minutes ago. Rewinding...
```

**Manual rewind with git:**
```bash
git log --oneline -10
# Find the checkpoint hash
git reset --soft abc1234
```

Using `--soft` keeps your changes staged so you can review what was undone.

## When to Use Rewind

- Claude took an approach you do not like.
- A change broke something and the fix would be harder than starting over.
- You want to try a different approach from the same starting point.
- An experiment did not work out.

## Best Practices

- **Check the diff before committing**: Always review what Claude changed with `git diff`.
- **Do not fear experimentation**: Checkpoints mean you can always go back.
- **Rewind early**: If you see Claude going in the wrong direction, stop it and rewind. Do not wait until it finishes.
- **Make your own checkpoints**: Before asking Claude to do something risky, commit your current work manually.
- **Use plan mode for big tasks**: Plan first, then execute. This reduces the need for rewinding.

## Limitations

- Checkpoints are local git commits. They are not pushed to remote.
- If you `git push`, checkpoints before the push cannot undo the push.
- Destructive commands outside git (like deleting untracked files) are not covered.
- Checkpoints do not save external state. Database changes, API calls, and deployed code are not affected.
- If you start a new session, Claude may not remember old checkpoints. Use `git log` to find them manually.

## Tips

- Combine checkpoints with plan mode. Plan first, checkpoint before implementation, rewind if the plan does not work.
- Use `git stash` if you want to save work-in-progress without a commit.
- You can create branches from checkpoints if you want to explore two approaches in parallel.
