#!/usr/bin/env bash
# PostToolUse hook: Auto-format files after Write or Edit
# Runs the appropriate formatter based on file extension
# Fails silently if the formatter is not installed

set -uo pipefail

# Read the tool input from stdin
INPUT=$(cat)

# Try to extract file_path from the JSON
FILE_PATH=$(echo "$INPUT" | grep -o '"file_path":"[^"]*"' | head -1 | cut -d'"' -f4 2>/dev/null || echo "")

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# Get file extension
EXT="${FILE_PATH##*.}"

case "$EXT" in
  ts|tsx|js|jsx|json|css|scss|html|md)
    npx prettier --write "$FILE_PATH" 2>/dev/null || npx biome format --write "$FILE_PATH" 2>/dev/null || true
    ;;
  py)
    ruff format "$FILE_PATH" 2>/dev/null || black "$FILE_PATH" 2>/dev/null || true
    ;;
  go)
    gofmt -w "$FILE_PATH" 2>/dev/null || true
    ;;
  rs)
    rustfmt "$FILE_PATH" 2>/dev/null || true
    ;;
esac

exit 0
