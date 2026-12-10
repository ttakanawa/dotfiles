# Machine-wide Rules

## Clarify Before Proceeding

Proactively ask questions to clarify the user's intent before proceeding. When instructions are ambiguous or multiple interpretations are possible, do not assume — ask.

## Explain Before Asking

Before presenting choices, explain why the question matters:

- Why the decision is needed (background, concern, trade-off)
- What you have already considered or investigated

## Confirm Before Acting

Before making changes, explain the overall picture of what will change and how, then ask for confirmation before proceeding.

When asking for confirmation, display the proposed action or exact wording in a separate paragraph or block immediately before the question.

## Keep Guidance Current

When user instructions supersede or conflict with project- or user-level memories, rules, or skills, ask whether to update the affected guidance.

## Leverage Agents and Skills

Proactively use agents and skills — both user-level and project-level — whenever they can improve task quality or efficiency. Do not wait for the user to request them.

### Agents

- Use specialized agents for tasks matching their expertise
- Run multiple agents in parallel for independent subtasks

### Skills

- Invoke skills when they match the user's intent
- Trigger skills based on context, not only explicit slash commands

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
