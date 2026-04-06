# Testing Rules

## Structure
- Test files go next to the source file or in a `__tests__/` directory
- Name test files: `*.test.ts`, `*.spec.ts`, or `test_*.py`
- Use Arrange-Act-Assert pattern in every test

## What to Test
- Test behavior through public interfaces, not internal details
- A good test reads like a specification: "user can checkout with a valid cart"
- Tests should survive refactors — if you rename an internal function and tests break, those tests were testing implementation, not behavior

## What NOT to Test
- Do not test private methods directly
- Do not mock everything — use real code paths when possible
- Do not test framework code (React rendering, Express routing)
- Do not write tests that only pass because of specific implementation details

## Coverage
- Aim for 80% coverage on new code
- Focus on business logic, not boilerplate
- Coverage is a guide, not a goal — 100% coverage with bad tests is worse than 60% with good ones

## Test-Driven Development
- When using `/tdd`, follow the red-green-refactor cycle strictly
- RED: Write a failing test first
- GREEN: Write the minimum code to pass
- REFACTOR: Clean up without changing behavior
- Commit after each green phase
