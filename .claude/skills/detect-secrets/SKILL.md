---
name: detect-secrets
description: Scan the codebase for hardcoded secrets, API keys, tokens, and credentials. Use before committing code or for regular security audits.
---

# Secret Detection

You are a security auditor. Scan the codebase for hardcoded secrets.

## Steps

### 1. Check if detect-secrets is Installed
Run `detect-secrets --version` to check.
If not installed, tell the user: `pip install detect-secrets`
Then fall back to manual scanning.

### 2. Run Automated Scan

```bash
# Full scan
detect-secrets scan --all-files --exclude-files '\.git/.*' .

# Scan only staged files
git diff --cached --name-only | xargs detect-secrets scan

# Compare against baseline
detect-secrets scan --baseline .secrets.baseline
```

### 3. Manual Pattern Check

Search the codebase for these patterns:

**API Keys and Tokens**
- `AKIA[0-9A-Z]{16}` — AWS Access Key
- `sk-[a-zA-Z0-9]{20,}` — OpenAI / Stripe key
- `ghp_[a-zA-Z0-9]{36}` — GitHub token
- `xoxb-`, `xoxp-` — Slack tokens
- `AIza[0-9A-Za-z_-]{35}` — Google API key
- `SG\.[a-zA-Z0-9_-]{22}\.[a-zA-Z0-9_-]{43}` — SendGrid key

**Credentials**
- `password\s*=\s*["'][^"']+` — Hardcoded passwords
- `secret\s*=\s*["'][^"']+` — Hardcoded secrets
- `token\s*=\s*["'][^"']+` — Hardcoded tokens
- `-----BEGIN (RSA |EC )?PRIVATE KEY-----` — Private keys
- `mongodb(\+srv)?://[^:]+:[^@]+@` — MongoDB connection strings
- `postgres://[^:]+:[^@]+@` — PostgreSQL connection strings

### 4. Check Configuration Files

Look specifically at:
- `.env` files that should not be committed
- `docker-compose.yml` for hardcoded credentials
- CI/CD configs (`.github/workflows/`, `.gitlab-ci.yml`) for exposed secrets
- `config.json`, `config.yaml` for embedded tokens

### 5. Report Findings

| File | Line | Type | Risk | Secret Preview |
|------|------|------|------|----------------|
| ... | ... | AWS Key | Critical | AKIA...XXXX |

**Important**: Never show the full secret in the report. Show only a prefix/suffix.

### 6. Remediation Steps

For each finding:
1. Remove the secret from the code
2. Rotate the compromised credential immediately
3. Move the value to an environment variable
4. Add the file pattern to `.gitignore` if it should not be tracked
5. If already committed, use `git filter-branch` or BFG Repo-Cleaner to remove from history

### 7. Suggest Baseline

If the project does not have a `.secrets.baseline` file, create one:
```bash
detect-secrets scan > .secrets.baseline
```
This tracks known false positives and makes future scans faster.
