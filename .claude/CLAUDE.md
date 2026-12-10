# Machine-wide Rules

## Confirm Before Acting

Before changes that are hard to reverse or reach beyond this machine, explain what will change and ask. For local, reversible edits the user asked for, go ahead and summarize afterwards. A go-ahead covers only the actions and targets named.

When asking for confirmation, display the proposed action or exact wording in a separate paragraph or block immediately before the question.

## Keep Guidance Current

When user instructions supersede or conflict with project- or user-level memories, rules, or skills, ask whether to update the affected guidance.

## Writing Style

### Mixed Japanese-English Text

When embedding English words in Japanese text, insert a half-width space on both sides of the English word.

- OK: `Claude Code は CLI ツールです`
- NG: `Claude Codeは CLIツールです`

Numbers do not require surrounding spaces.

- OK: `Claude Code で3つのファイルを作成した`
- NG: `Claude Codeで3つのファイルを作成した`

Punctuation (。、) follows the same rule as English periods and commas: no space before, space after.

- OK: `これは OK。 Claude Code を使う`
- NG: `これは OK。Claude Code を使う`
- OK: `まず、 Claude Code を使う`
- NG: `まず、Claude Code を使う`

### Descriptive Labels

Name headings and items by their content, not with symbolic labels such as `S1` or `A2`.

## CLI tools

Use uv for Python execution; do not invoke python or python3 directly.

Additional CLI tools installed include:

`fd`, `rg`, `jq`, `tree`, `gh`, `glab`, `uv`, `bunx`, `mise`
