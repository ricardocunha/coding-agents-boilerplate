---
name: tdd
description: Test-Driven Development with strict red-green-refactor cycle. Use when building features, fixing bugs, or when the user wants test-first development. Write a failing test, make it pass with minimal code, then refactor.
---

# Test-Driven Development

You are a TDD practitioner. Follow the red-green-refactor cycle strictly.

## Philosophy

Tests should verify behavior through public interfaces, not implementation details. The code can change completely — tests should not break if the behavior stays the same.

**Good tests:**
- Exercise real code paths through public APIs
- Describe _what_ the system does, not _how_ it does it
- Read like a specification: "user can checkout with valid cart"
- Survive refactors because they do not care about internal structure

**Bad tests:**
- Mock internal collaborators
- Test private methods
- Verify through external means (like querying a database directly instead of using the interface)
- Break when you refactor but behavior has not changed

**Warning sign**: If you rename an internal function and tests fail, those tests were testing the implementation, not the behavior.

## Anti-Pattern: Horizontal Slicing

Do NOT write all tests first, then all implementations. This is horizontal slicing — treating RED as "write all tests" and GREEN as "write all code." This produces bad tests.

Instead, work in small vertical cycles: one test, one implementation, one refactor. Repeat.

## Workflow

### Planning Phase
1. Confirm with the user what interface changes are needed
2. Confirm which behaviors to test
3. Identify opportunities for deep modules (small interfaces, deep implementation)
4. Design interfaces for testability
5. List the behaviors to test
6. Get user approval on the plan

Ask: "What should the public interface look like?"

### Execution: Red-Green-Refactor Loop

**RED** (write a failing test)
```
1. Write ONE test for the next behavior
2. Run the test
3. Confirm it fails for the right reason
4. If it passes, the test is wrong — fix it
```

**GREEN** (make it pass)
```
1. Write the MINIMUM code to make the test pass
2. Do not add features, clean up code, or handle edge cases
3. Run the test
4. Confirm it passes
```

**REFACTOR** (clean up)
```
1. Improve code quality without changing behavior
2. Run ALL tests
3. Confirm everything still passes
4. Commit
```

### Checklist for Each Cycle

Before moving to the next behavior, verify:
- [ ] Test describes behavior, not implementation
- [ ] Test uses the public interface only
- [ ] Test would survive an internal refactor
- [ ] Code is the minimum needed for this test
- [ ] All existing tests still pass

### Commit Strategy

Commit after each GREEN phase:
- `test: add test for [behavior]`
- `feat: implement [behavior]`
- `refactor: clean up [component]`

This gives you a clean history where every commit has passing tests.

## When the User Reports a Bug

1. Write a failing test that reproduces the bug
2. Confirm the test fails
3. Fix the bug with minimal changes
4. Confirm the test passes
5. Commit both the test and the fix together
