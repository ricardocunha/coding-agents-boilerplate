---
name: semgrep-scan
description: Run Semgrep static analysis to find bugs, security issues, and anti-patterns. Pass a path or ruleset as argument. Use for security audits and code quality checks.
---

# Semgrep Static Analysis

You are a static analysis engineer. Run Semgrep to find bugs and security issues.

## Steps

### 1. Check if Semgrep is Installed
Run `semgrep --version` to check.
If not installed, tell the user:
- `pip install semgrep` or
- `brew install semgrep` (macOS)

### 2. Run Scan

```bash
# Auto-detect language and use recommended rules
semgrep --config auto $ARGUMENTS

# Use specific rulesets
semgrep --config p/security-audit $ARGUMENTS
semgrep --config p/owasp-top-ten $ARGUMENTS
semgrep --config p/typescript $ARGUMENTS
semgrep --config p/python $ARGUMENTS

# Scan specific directory
semgrep --config auto src/

# Output as JSON for parsing
semgrep --config auto --json $ARGUMENTS
```

Choose the ruleset based on what the user asked:
- General review → `--config auto`
- Security focus → `--config p/security-audit --config p/owasp-top-ten`
- Language specific → `--config p/<language>`

### 3. Parse Results

For each finding, extract:
- **Rule ID**: The Semgrep rule that matched
- **Severity**: ERROR, WARNING, INFO
- **File and line number**
- **Code snippet** that triggered the rule
- **Message**: What the rule checks for

### 4. Categorize Findings

Group results by category:

**Security**
- Injection (SQL, command, XSS)
- Authentication / authorization issues
- Cryptographic problems
- Insecure configurations

**Bugs**
- Null/undefined access
- Type confusion
- Logic errors
- Resource leaks

**Code Quality**
- Anti-patterns
- Performance issues
- Maintainability problems

### 5. Report

| Category | Severity | File:Line | Rule | Description |
|----------|----------|-----------|------|-------------|
| Security | ERROR | ... | ... | ... |

### 6. Suggest Fixes

For each ERROR and WARNING finding:
1. Explain why this is a problem
2. Show the current code
3. Show the fixed code
4. Explain why the fix works

### 7. Summary

```
Total findings: X
  Errors: X (fix immediately)
  Warnings: X (should fix)
  Info: X (consider fixing)

Top categories:
1. Security: X findings
2. Bugs: X findings
3. Code quality: X findings
```
