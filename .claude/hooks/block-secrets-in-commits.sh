#!/usr/bin/env bash
# PreToolUse hook: Block git commits that contain secrets
# Checks staged files for common secret patterns before allowing a commit
# Exit 0 = allow, Exit 2 = block

set -uo pipefail

# Read the tool input from stdin
INPUT=$(cat)

# Extract the command
COMMAND=$(echo "$INPUT" | grep -o '"command":"[^"]*"' | head -1 | cut -d'"' -f4 2>/dev/null || echo "")

# Only check git commit commands
if ! echo "$COMMAND" | grep -q "git commit"; then
  exit 0
fi

# Get list of staged files
STAGED_FILES=$(git diff --cached --name-only 2>/dev/null || echo "")

if [ -z "$STAGED_FILES" ]; then
  exit 0
fi

# Patterns that indicate secrets
SECRET_PATTERNS=(
  'AKIA[0-9A-Z]{16}'                    # AWS Access Key
  'sk-[a-zA-Z0-9]{20,}'                 # OpenAI / Stripe secret key
  'ghp_[a-zA-Z0-9]{36}'                 # GitHub personal access token
  'gho_[a-zA-Z0-9]{36}'                 # GitHub OAuth token
  'xoxb-[0-9]+-[a-zA-Z0-9]+'           # Slack bot token
  'xoxp-[0-9]+-[a-zA-Z0-9]+'           # Slack user token
  'AIza[0-9A-Za-z_-]{35}'              # Google API key
  'password\s*=\s*["\x27][^"\x27]+'     # Hardcoded passwords
  'secret\s*=\s*["\x27][^"\x27]+'       # Hardcoded secrets
)

FOUND_SECRETS=false

for FILE in $STAGED_FILES; do
  if [ ! -f "$FILE" ]; then
    continue
  fi

  for PATTERN in "${SECRET_PATTERNS[@]}"; do
    if grep -qE "$PATTERN" "$FILE" 2>/dev/null; then
      echo "BLOCKED: Possible secret found in $FILE matching pattern: $PATTERN"
      FOUND_SECRETS=true
    fi
  done
done

if [ "$FOUND_SECRETS" = true ]; then
  echo ""
  echo "Remove secrets from staged files before committing."
  echo "Use .env files for sensitive values and make sure .env is in .gitignore."
  exit 2
fi

exit 0
