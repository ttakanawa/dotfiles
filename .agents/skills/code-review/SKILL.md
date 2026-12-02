---
name: code-review
description: Unified code review for GitLab MRs, GitHub PRs, commit hashes, or git diffs. Covers architecture, guidelines, security, code quality, performance, readability, and licensing.
allowed-tools: Bash(echo $CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS)
---

# Code Review

## Supported Review Targets

Determine the review target from user input or arguments:

| Target | How to detect | Command to get diff |
| ------ | ------ | ------ |
| GitLab MR | GitLab URL or MR number in a GitLab repository | `glab mr view -F json <ID>` for context and `glab mr diff <ID> --raw` for the diff |
| GitHub PR | GitHub URL or PR number in a GitHub repository | `gh pr view <ID> --json title,body,baseRefName,headRefName` for context and `gh pr diff <ID> --color=never` for the diff |
| Commit hash(es) | 1+ SHA strings (7-40 chars) | Single: `git diff <hash>^..<hash>` / Multiple: `git diff <first>^..<last>` |
| Git diff (default) | No arguments given | `git diff --staged` then `git diff` (fallback: `git log --oneline -5`) |

## Workflow

### Step 1: Identify review target

Parse arguments to determine which target type. If ambiguous, ask the user.

### Step 2: Gather context

- **MR/PR**: Fetch title, description, source/target branches. Read the description carefully for spec, implementation notes, and review points.
- **Commits/Diff**: Run the appropriate diff command.

### Step 3: Get the big picture

Collect file names and line counts for the same changes as Step 2. Use the same Git diff range with `--numstat` or pipe the downloaded patch through `git apply --numstat`.

### Step 4: Choose execution mode

**Codex:** Delegate to the named review agents in Step 5. If the client only exposes general-purpose subagents, assign one category per subagent and include the corresponding checklist from the table in its prompt.

**Claude Code:** Check the environment variable to determine available modes.

  ```bash
  echo $CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS
  ```

| Mode | Description | When available |
| ------ | ------------- | --------------- |
| **Subagents** | Spawn a subagent per category for parallel review. **Note:** background subagents cannot request tool permissions interactively — if the user has not pre-approved Read/Bash, agents may fail. Warn the user of this risk when presenting this option. | Always |
| **Teammates** | Spawn a teammate per category for parallel review | Only when `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` is `"1"` or `"true"` |

If Teammates is available, present both options. Otherwise, use Subagents directly.

### Step 5: Execute review

Spawn one reviewer per category. Each named agent reads its own checklist.

| Agent | Category and checklist |
| ------ | ------ |
| `review-architecture` | [Architecture](references/architecture.md) |
| `review-guidelines` | [Guidelines](references/guidelines.md) |
| `review-security` | [Security](references/security.md) |
| `review-code-quality` | [Code Quality](references/code-quality.md) |
| `review-performance` | [Performance](references/performance.md) |
| `review-readability` | [Readability](references/readability.md) |
| `review-license` | [License](references/license.md) |

Each agent's prompt **must** include all of the following context so the agent can work without fetching it:

1. **Diff output** — The full diff from Step 2
2. **File list with line counts** — The `--stat` output from Step 3
3. **PR/MR description** — Title, description, and review points (if applicable)

Run independent reviews in parallel up to the client's concurrency limit. As slots become available, dispatch the remaining categories. Wait for all seven results and consolidate duplicate findings before counting them.

### Step 6: Report findings

Use the output format below. Organize findings by severity.

## Output Format

For each issue:

  ```text
  #N [SEVERITY][Category] Short description of the issue
  File: path/to/file:line_number
  Issue: Detailed explanation of the problem
  Fix: How to fix it

  // NG
  problematic code

  // OK
  fixed code
  ```

Severity levels: `CRITICAL` > `HIGH` > `MEDIUM` > `LOW`

Categories: `Architecture` / `Guidelines` / `Security` / `Code Quality` / `Performance` / `Readability` / `License`

### Summary Table

End every review with:

  ```markdown
  ## Review Summary

  | Severity | Count | Status |
  | ------ | ------ | ------ |
  | CRITICAL | 0     | pass   |
  | HIGH     | 0     | pass   |
  | MEDIUM   | 0     | info   |
  | LOW      | 0     | note   |

  Verdict: APPROVE / WARNING / BLOCK
  ```

## Approval Criteria

| Verdict | Condition |
| ------ | ------ |
| APPROVE | No CRITICAL or HIGH issues |
| WARNING | HIGH issues only (can merge with caution) |
| BLOCK | CRITICAL issues found — must fix before merge |
