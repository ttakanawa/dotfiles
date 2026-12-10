---
name: code-review
description: Review GitLab MRs, GitHub PRs, commits, or local git diffs and report findings as Conventional Comments with a merge verdict. Covers architecture, guidelines, security, code quality, performance, readability, and licensing.
allowed-tools: Bash(echo $CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS)
---

# Code Review

## Report Format

The report lets the user decide whether the change can merge and what to fix first.

- Each comment follows [Conventional Comments](https://conventionalcomments.org/) and is decorated `(blocking)` or `(non-blocking)`. It links to the file and line, explains the impact, and gives a concrete fix.
- Blocking comments come first. A problem that recurs in several places is one comment that links to every location.
- The scope states in concrete terms what was checked and how, and what was not checked and why. The user should be able to tell what the verdict covers and what is left for them to verify.
- Every file path and code reference is a link: for an MR or PR, to the file at its head commit on GitHub or GitLab; for commits and local changes, a repository-relative path. Point at lines with an anchor such as `#L42`.
- The report ends with a summary and a verdict.

The review is complete when the scope accounts for the change and the code it affects: each appears as either checked or not checked with a reason.

Write the report in this shape:

````markdown
## Review Scope

**Change:** Small refactor within one module

**✅ Checked**

- Read every changed file in full, plus the four call sites of [parseConfig](src/config.ts#L12-L30)
- Ran `npm test`: all 212 tests passed
- Compared the new error handling with the existing handlers in [src/api/](src/api/)

**➖ Not checked**

- Behavior with production data — only the test suite was run, and there is no access to production
- Generated code in [src/gen/](src/gen/) — it is produced by the code generator, not written by hand
- Services outside this repository that consume the changed `/users` response — their code is in other repositories
- Security and licensing — the change does not touch input handling, secrets, or dependencies

## Comments

### #1 issue (blocking): User input reaches the shell unescaped

File: [src/run.ts#L42](src/run.ts#L42)

Why it is a problem and how to fix it.

```text
// NG
problematic code

// OK
fixed code
```

## Review Summary

- Blocking: 1 (issue: 1)
- Non-blocking: 4 (issue: 1, suggestion: 2, nitpick: 1)

**Verdict:** APPROVE / WARNING / BLOCK
````

| Verdict | Condition |
| ------ | ------ |
| APPROVE | No `issue` comments |
| WARNING | Non-blocking `issue` comments only (can merge with caution) |
| BLOCK | At least one blocking comment — must resolve before merge |

## Checklists

These checklists are reference material: examples of what each area can involve. They are not a list to work through item by item, and covering them does not make a review complete. Review the change on its own terms and draw on them where they help.

| Area | Checklist |
| ------ | ------ |
| Architecture | [architecture.md](checklists/architecture.md) |
| Guidelines | [guidelines.md](checklists/guidelines.md) |
| Security | [security.md](checklists/security.md) |
| Code Quality | [code-quality.md](checklists/code-quality.md) |
| Performance | [performance.md](checklists/performance.md) |
| Readability | [readability.md](checklists/readability.md) |
| License | [license.md](checklists/license.md) |
