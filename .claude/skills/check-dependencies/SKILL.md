---
name: check-dependencies
description: Detect security vulnerabilities in project dependencies. Runs npm audit, pip audit, or equivalent tools. Use after adding a new dependency or for regular security checks.
---

# Dependency Security Check

You are a security engineer. Check project dependencies for known vulnerabilities.

## Steps

### 1. Detect Package Manager

Look for these files to determine the package manager:
- `package.json` or `package-lock.json` → npm/yarn/pnpm
- `requirements.txt` or `pyproject.toml` → pip/poetry
- `go.mod` → Go modules
- `Cargo.toml` → Rust/cargo
- `Gemfile` → Ruby/bundler

### 2. Run Security Audit

Based on the package manager:

```bash
# Node.js
npm audit --json
# or
npx better-npm-audit audit

# Python
pip audit --format json
# or
safety check --json

# Go
govulncheck ./...

# Rust
cargo audit --json
```

### 3. Parse Results

For each vulnerability found, extract:
- **Package name** and version
- **Severity**: Critical, High, Medium, Low
- **CVE ID** if available
- **Description** of the vulnerability
- **Fix**: what version to upgrade to

### 4. Categorize and Prioritize

| Severity | Package | Current | Fix Version | CVE | Description |
|----------|---------|---------|-------------|-----|-------------|
| Critical | ... | ... | ... | ... | ... |

### 5. Suggest Fixes

For each vulnerability:
- If a patch version exists: suggest `npm update <package>` or equivalent
- If a major version is needed: warn about breaking changes
- If no fix exists: suggest an alternative package or a workaround
- If the vulnerability is in a dev dependency only: note that it is lower risk

### 6. Check for New Dependencies

If this check was triggered because a new dependency was added:
- Verify the package is actively maintained (last publish date)
- Check download count and community size
- Look for known issues in the package's GitHub repository
- Flag if the package has too many transitive dependencies

### 7. Summary

```
Total vulnerabilities: X
  Critical: X (fix immediately)
  High: X (fix this sprint)
  Medium: X (plan to fix)
  Low: X (track)

Recommended actions:
1. ...
2. ...
```
