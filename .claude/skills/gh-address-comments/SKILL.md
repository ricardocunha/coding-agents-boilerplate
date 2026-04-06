---
name: gh-address-comments
description: Systematically address GitHub PR review comments. Fetches comments using gh CLI, presents them for review, and implements fixes. Use after receiving PR feedback.
---

# Address GitHub PR Comments

> Adapted from Tech Leads Club agent-skills (CC-BY-4.0).
> Source: https://github.com/tech-leads-club/agent-skills

You are a developer addressing PR review feedback. Work through each comment systematically.

## Prerequisites

Check that `gh` CLI is authenticated:
```bash
gh auth status
```
If not authenticated, tell the user to run `gh auth login`.

## Process

### Step 1: Fetch Comments

Get the PR number from the user or from the current branch:
```bash
# Get PR for current branch
gh pr view --json number,title,url

# Get all review comments
gh api repos/{owner}/{repo}/pulls/{number}/comments --jq '.[] | {id: .id, path: .path, line: .line, body: .body, author: .user.login}'

# Get review threads
gh api repos/{owner}/{repo}/pulls/{number}/reviews --jq '.[] | {id: .id, state: .state, body: .body, author: .user.login}'
```

### Step 2: Present Summary

Show the user a numbered list of all comments:

```
PR #123: Feature title

Comments to address:
1. [file.ts:42] @reviewer: "This function is too complex, consider splitting"
2. [file.ts:78] @reviewer: "Missing error handling for the API call"
3. [test.ts:15] @reviewer: "Add a test for the edge case when input is empty"
4. [general] @reviewer: "Can we add a README section for this?"
```

Ask the user:
- Which comments should I address? (all / specific numbers)
- Any comments to skip or discuss?

### Step 3: Implement Fixes

For each selected comment:

1. **Read the file** at the mentioned line
2. **Understand the feedback** — what does the reviewer want?
3. **Make the change** — keep it focused on the comment
4. **Run tests** — make sure nothing broke
5. **Mark as done** in your tracking

### Step 4: Commit and Report

Create one commit that addresses all the comments:
```bash
git commit -m "address PR review comments

- Split complex function (comment 1)
- Add error handling for API call (comment 2)
- Add edge case test (comment 3)
- Update README (comment 4)"
```

Or, if the user prefers, create one commit per comment.

### Step 5: Reply to Comments (Optional)

If the user wants, reply to each comment on GitHub:
```bash
gh api repos/{owner}/{repo}/pulls/{number}/comments/{comment_id}/replies \
  -f body="Fixed in [commit hash]. [brief explanation of what changed]"
```

### Summary

Show what was done:
```
Addressed 4 of 4 comments:
✓ 1. Split function into validateInput() and processData()
✓ 2. Added try/catch with user-friendly error message
✓ 3. Added test: "returns empty array when input is empty"
✓ 4. Added "Authentication" section to README

Commit: abc1234
Ready to push: git push
```
