# Hooks

## What are Hooks?

Hooks are shell commands or scripts that run automatically when Claude uses a tool. They let you add custom behavior before or after Claude takes an action.

Examples:
- Block dangerous commands before they run
- Auto-format files after Claude edits them
- Scan for secrets before Claude commits code

## Hook Lifecycle Events

| Event | When it Runs | Common Uses |
|-------|-------------|-------------|
| `PreToolUse` | Before a tool runs | Block dangerous commands, validate inputs |
| `PostToolUse` | After a tool runs | Format files, run linting, log actions |
| `Stop` | When Claude finishes a turn | Run final checks, generate summaries |

## How Hooks Work

1. You define hooks in `.claude/settings.json`
2. Each hook has a **matcher** (which tool triggers it) and a **command** (what to run)
3. The hook receives JSON on stdin with the tool name and input
4. Exit code 0 = allow, Exit code 2 = block (for PreToolUse)

## Configuration Format

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "bash .claude/hooks/block-destructive.sh"
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "bash .claude/hooks/auto-format.sh",
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

## Matcher Syntax

| Pattern | Matches |
|---------|---------|
| `Bash` | All Bash tool calls |
| `Write` | All Write tool calls |
| `Write\|Edit` | Write OR Edit tool calls |
| `*` | All tool calls |

## JSON Input Format

Your hook script receives JSON on stdin:

For PreToolUse:
```json
{
  "tool_name": "Bash",
  "tool_input": {
    "command": "rm -rf node_modules"
  }
}
```

For PostToolUse:
```json
{
  "tool_name": "Write",
  "tool_input": {
    "file_path": "/path/to/file.ts",
    "content": "..."
  },
  "tool_output": "File created successfully"
}
```

## Exit Codes

| Code | Meaning | Effect |
|------|---------|--------|
| 0 | OK | Tool proceeds normally |
| 2 | Block | Tool is blocked with error message (PreToolUse only) |
| Other | Error | Logged but tool proceeds |

## Hooks Included in This Boilerplate

### block-destructive.sh (PreToolUse -> Bash)
Blocks dangerous commands like `rm -rf /`, `sudo`, `DROP DATABASE`.

### auto-format.sh (PostToolUse -> Write|Edit)
Runs the appropriate formatter (Prettier, Biome, Ruff, gofmt) after file changes.

### block-secrets-in-commits.sh (PreToolUse -> Bash)
Scans staged files for API keys, tokens, and passwords before allowing a git commit.

## Writing Your Own Hook

1. Create a script in `.claude/hooks/`
2. Read JSON from stdin
3. Do your check or action
4. Exit with the right code
5. Add the hook to `.claude/settings.json`

Example: A hook that logs all Bash commands to a file:
```bash
#!/usr/bin/env bash
INPUT=$(cat)
COMMAND=$(echo "$INPUT" | grep -o '"command":"[^"]*"' | head -1 | cut -d'"' -f4)
echo "$(date) $COMMAND" >> /tmp/claude-commands.log
exit 0
```

## Hook Types

| Type | Description |
|------|-------------|
| `command` | Run a shell command |
| `http` | Send an HTTP request |
| `prompt` | Inject a prompt into Claude's context |
| `agent` | Run a subagent |
