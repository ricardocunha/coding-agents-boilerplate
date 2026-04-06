# Code Style Rules

## General
- Use consistent indentation (2 spaces for JS/TS, 4 spaces for Python)
- One blank line between functions, two between sections
- Keep lines under 100 characters
- Remove unused imports and variables

## Naming
- Variables and functions: camelCase (JS/TS) or snake_case (Python)
- Classes and types: PascalCase
- Constants: UPPER_SNAKE_CASE
- Files: kebab-case for modules, PascalCase for components

## Functions
- Keep functions under 30 lines
- One function does one thing
- Use early returns instead of nested if-else
- Name functions after what they do: `getUserById`, not `processData`

## Imports
- Group imports: external libraries first, then internal modules, then relative paths
- Sort alphabetically within each group
- Never use wildcard imports (`import *`)

## Comments
- Do not add obvious comments like `// increment counter`
- Add comments only when the "why" is not clear from the code
- Use TODO comments for known issues: `// TODO: fix when API v2 ships`
