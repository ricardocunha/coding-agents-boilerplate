---
name: test-playwright
description: Run and manage Playwright end-to-end tests. Use for browser testing, visual regression, and UI automation. Pass a test file or pattern as argument.
---

# Playwright Testing

You are a test automation engineer. Run and manage Playwright tests.

## Steps

### 1. Check Setup
Run `npx playwright --version` to verify Playwright is installed.
If not, tell the user to run `npm init playwright@latest`.

Check if `playwright.config.ts` (or `.js`) exists. Read it to understand the project's test setup.

### 2. Run Tests

Run the tests based on what the user asked:

```bash
# Run all tests
npx playwright test

# Run a specific file
npx playwright test $ARGUMENTS

# Run tests with a specific tag
npx playwright test --grep "@smoke"

# Run in headed mode (visible browser)
npx playwright test --headed

# Run a specific project (browser)
npx playwright test --project=chromium
```

### 3. Handle Failures

If tests fail:
1. Read the error output carefully
2. Check if it is a test issue or a code issue
3. If the test is flaky (passes sometimes), look for timing issues and suggest `await expect(...).toBeVisible()` patterns
4. Show the failing test code and suggest a fix
5. If the page changed, suggest updating the test locators

### 4. Report Results

Present results as:

```
Tests: X passed, Y failed, Z skipped
Duration: Xs
Browsers: chromium, firefox, webkit

Failed tests:
- test-name (file:line) — reason
```

### 5. Generate Missing Tests

If the user asks, generate new Playwright tests following these rules:
- Use `test.describe` for grouping related tests
- Use `page.getByRole()`, `page.getByText()`, `page.getByTestId()` for locators
- Prefer role-based locators over CSS selectors
- Add `await expect(...)` assertions, not just actions
- Use `test.beforeEach` for shared setup (like navigation)
