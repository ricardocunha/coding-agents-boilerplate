#!/usr/bin/env bash
# Setup script for Claude Code Boilerplate
# Run this after cloning to configure your local environment.

set -euo pipefail

echo "=== Claude Code Boilerplate Setup ==="
echo ""

# Check required tools
MISSING=()

if ! command -v git &> /dev/null; then
  MISSING+=("git")
fi

if ! command -v gh &> /dev/null; then
  MISSING+=("gh (GitHub CLI) — install from https://cli.github.com/")
fi

if ! command -v node &> /dev/null; then
  MISSING+=("node — install from https://nodejs.org/")
fi

if [ ${#MISSING[@]} -gt 0 ]; then
  echo "Missing required tools:"
  for TOOL in "${MISSING[@]}"; do
    echo "  - $TOOL"
  done
  echo ""
  echo "Install the missing tools and run this script again."
  exit 1
fi

echo "All required tools found."
echo ""

# Copy example files if they do not exist
if [ ! -f ".mcp.json" ]; then
  cp .mcp.json.example .mcp.json
  echo "Created .mcp.json from template. Edit it to add your MCP servers."
else
  echo ".mcp.json already exists. Skipping."
fi

if [ ! -f "CLAUDE.local.md" ]; then
  cp CLAUDE.local.md.example CLAUDE.local.md
  echo "Created CLAUDE.local.md from template. Edit it with your personal preferences."
else
  echo "CLAUDE.local.md already exists. Skipping."
fi

if [ ! -f ".claude/settings.local.json" ]; then
  echo '{}' > .claude/settings.local.json
  echo "Created .claude/settings.local.json (empty). Add your local permissions here."
else
  echo ".claude/settings.local.json already exists. Skipping."
fi

# Create directories
mkdir -p docs/specs docs/prd docs/design

echo ""

# Check optional tools
echo "Optional tools (for skills):"

check_optional() {
  if command -v "$1" &> /dev/null; then
    echo "  [ok] $1"
  else
    echo "  [--] $1 — $2"
  fi
}

check_optional "semgrep" "pip install semgrep (for /semgrep-scan)"
check_optional "detect-secrets" "pip install detect-secrets (for /detect-secrets)"
check_optional "playwright" "npx playwright install (for /test-playwright)"

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Next steps:"
echo "  1. Edit CLAUDE.md with your project details"
echo "  2. Edit .mcp.json with your MCP server tokens"
echo "  3. Edit CLAUDE.local.md with your personal preferences"
echo "  4. Start Claude Code and try: /interview-me"
echo ""
