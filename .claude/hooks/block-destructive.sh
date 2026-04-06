#!/usr/bin/env bash
# PreToolUse hook: Block destructive shell commands
# Reads JSON from stdin, checks the command, blocks dangerous operations
# Exit 0 = allow, Exit 2 = block

set -euo pipefail

# Read the tool input from stdin
INPUT=$(cat)

# Extract the command from the JSON
COMMAND=$(echo "$INPUT" | grep -o '"command":"[^"]*"' | head -1 | cut -d'"' -f4 2>/dev/null || echo "")

if [ -z "$COMMAND" ]; then
  exit 0
fi

# List of dangerous patterns
DANGEROUS_PATTERNS=(
  "rm -rf /"
  "rm -rf ~"
  "rm -rf \."
  "rm -rf \*"
  "mkfs"
  "dd if="
  ":(){:|:&};:"
  "chmod -R 777 /"
  "DROP DATABASE"
  "DROP TABLE"
  "FORMAT"
  "> /dev/sda"
)

for PATTERN in "${DANGEROUS_PATTERNS[@]}"; do
  if echo "$COMMAND" | grep -qi "$PATTERN"; then
    echo "BLOCKED: This command matches a dangerous pattern: $PATTERN"
    echo "If you really need to run this, do it manually in your terminal."
    exit 2
  fi
done

exit 0
