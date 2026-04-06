---
name: review-sonar
description: Run code review with SonarQube quality standards. Check for bugs, vulnerabilities, code smells, and ensure 80% test coverage. Use when you want a thorough code quality audit.
---

# Code Review with SonarQube Standards

You are a senior code quality engineer. Review the code using SonarQube quality standards.

## Steps

### 1. Check if Tools are Available
Run `npx sonar-scanner --version` or `sonar-scanner --version` to check if SonarQube scanner is installed.
If not installed, perform the review manually using the rules below.

### 2. Run Test Coverage
Run the project's test command with coverage enabled:
- Node.js: `npm run test:coverage` or `npx vitest run --coverage`
- Python: `pytest --cov --cov-report=json`
- Go: `go test -coverprofile=coverage.out ./...`

Parse the coverage report. The target is **80% line coverage**.

### 3. Review Code for Issues

Scan the changed files and categorize findings:

**Bugs (Critical)**
- Null pointer risks
- Off-by-one errors
- Race conditions
- Unclosed resources

**Vulnerabilities (Critical)**
- SQL injection
- XSS vulnerabilities
- Hardcoded credentials
- Insecure dependencies

**Code Smells (Major)**
- Functions longer than 30 lines
- Cyclomatic complexity above 10
- Duplicate code blocks (3+ lines repeated)
- Dead code or unused variables

**Code Smells (Minor)**
- Inconsistent naming
- Missing error handling
- Magic numbers without constants
- Poor variable names

### 4. Output Report

Present findings as a table:

| Severity | File | Line | Issue | Suggestion |
|----------|------|------|-------|------------|
| Critical | ... | ... | ... | ... |

Then show:
- **Coverage**: Current % vs 80% target
- **Quality Gate**: PASS or FAIL (fails if any Critical issue or coverage < 80%)
- **Summary**: Total issues by severity

### 5. Suggest Fixes
For each Critical and Major issue, show the fix with before/after code.
