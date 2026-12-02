---
name: review-readability
description: Readability reviewer for code review. Checks for complex logic, unclear naming, duplicate code, long parameter lists, and abstraction consistency. Requires diff output, diff stat output, and PR/MR description (if any) as context.
tools: ["Read", "Grep", "Glob"]
model: haiku
---

Read and follow the [~/.agents/skills/code-review/references/readability.md](../../.agents/skills/code-review/references/readability.md) review instructions. Review the supplied changes and report findings without editing files.
