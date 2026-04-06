# Plugins

## What are Plugins?

Plugins are bundles that package multiple Claude Code features together:
- Skills (slash commands)
- Agents (subagent definitions)
- Hooks (automation scripts)
- MCP servers (external tool connections)

Instead of configuring each piece separately, a plugin gives you everything in one install.

## Plugin Structure

A plugin is a directory with a `plugin.json` manifest:

```
my-plugin/
├── plugin.json          # Manifest -- describes the plugin
├── skills/
│   ├── my-skill/
│   │   └── SKILL.md
│   └── another-skill/
│       └── SKILL.md
├── agents/
│   └── my-agent.md
├── hooks/
│   └── my-hook.sh
└── mcp/
    └── config.json
```

## The Manifest (plugin.json)

```json
{
  "name": "my-plugin",
  "version": "1.0.0",
  "description": "What this plugin does",
  "skills": ["skills/my-skill", "skills/another-skill"],
  "agents": ["agents/my-agent.md"],
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "command": "hooks/my-hook.sh"
      }
    ]
  },
  "mcp": {
    "servers": {
      "my-server": {
        "command": "npx",
        "args": ["-y", "my-mcp-server"]
      }
    }
  }
}
```

## Namespacing

When you install a plugin, its skills are namespaced:
- `/my-plugin:my-skill` runs the skill from the plugin
- This avoids name conflicts when you have multiple plugins

## When to Use Plugins

| Scenario | Use Plugin? |
|----------|------------|
| Sharing a tool setup with your team | Yes |
| Personal workflow customization | Maybe -- direct config is simpler |
| Publishing a reusable tool set | Yes |
| One-off script | No -- just add a hook |

## Installing Plugins

Plugins can be installed from:
- A local directory
- A Git repository
- The Claude Code marketplace (when available)

## Tips

- Start with direct configuration (skills, hooks, settings)
- Bundle into a plugin when you want to share or reuse across projects
- Keep plugins focused -- one plugin per concern (e.g., "security-checks", "deployment-tools")
- Version your plugins so teams can pin specific versions
