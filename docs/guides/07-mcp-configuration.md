# MCP Server Configuration

## What is MCP?

MCP (Model Context Protocol) lets Claude connect to external tools and services. Instead of only reading files and running commands, Claude can interact with GitHub, Jira, Slack, Notion, and other tools directly.

## How to Add an MCP Server

Use the Claude CLI:

```bash
claude mcp add <name> -- <command> [args...]
# or for HTTP servers:
claude mcp add --transport http <name> <url>
```

MCP servers can be added at three scopes:

- **User** (`~/.claude/`): available in all your projects.
- **Project** (`.mcp.json`): shared with your team.
- **Local**: only for your machine.

## Setup Guide

This boilerplate includes a template at `.mcp.json.example`. Copy it and configure:

```bash
cp .mcp.json.example .mcp.json
```

### GitHub

```bash
claude mcp add --transport http github https://api.githubcopilot.com/mcp/
```

Gives Claude access to: repositories, issues, pull requests, code search.

### Atlassian (Jira + Confluence)

```bash
claude mcp add --transport http atlassian https://mcp.atlassian.com/v1/sse
```

One server covers both Jira and Confluence. Follow the OAuth flow when prompted. Gives Claude access to: Jira issues, Confluence pages, project boards.

### Slack

```bash
claude mcp add --transport http slack https://mcp.slack.com/sse
```

Gives Claude access to: send messages, read channels, search conversations.

### Notion

```bash
claude mcp add --transport http notion https://mcp.notion.com/mcp
```

Gives Claude access to: pages, databases, blocks.

### Context7 (Documentation Search)

```bash
claude mcp add context7 -- npx -y @upstash/context7-mcp
```

Gives Claude access to: up-to-date documentation for libraries and frameworks. Use this instead of having Claude guess API usage from training data.

### Tavily (Web Search)

```bash
claude mcp add tavily -- npx -y tavily-mcp
```

Set the API key in your environment: `TAVILY_API_KEY=your-key`

Gives Claude access to: web search with structured results.

## Authentication

Most MCP servers use OAuth:

1. Run the `claude mcp add` command.
2. A browser window opens for authentication.
3. Grant the permissions requested.
4. The token is saved locally.

For servers that need API keys, set them in `.mcp.json` under the `env` field. Keep `.mcp.json` in your `.gitignore` to avoid committing secrets.

## Verifying

Check that your MCP servers are working:

```bash
claude mcp list
```

In a Claude Code session, ask: "What MCP servers are available?" Claude will list all connected servers and their capabilities.

## Auto-Approval

To skip the MCP server approval prompt for project-defined servers, add to your settings:

```json
{
  "enableAllProjectMcpServers": true
}
```

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Server not connecting | Check `claude mcp list` for errors |
| Authentication expired | Run `claude mcp add` again to re-authenticate |
| Server not found | Check that the URL or command is correct |
| Permission denied | Check your OAuth scopes cover the needed actions |
| Timeout errors | The server may be slow to start. Try again. |
