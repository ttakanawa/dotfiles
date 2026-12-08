# dotfiles

Configuration files for my computer.

All documentation and comments in this repository are written in English.

## File Tree

```
.
├── .markdownlint.yaml           # markdownlint config
├── .zshenv                      # Sets XDG_CONFIG_HOME
├── .zshrc                       # Zsh main config (sources .config/zsh/)
├── .config/
│   ├── .gitignore               # Ignore non-dotfiles dirs (gh, emacs, etc.)
│   ├── zsh/
│   │   ├── plugins.zsh          # sheldon, zoxide, direnv, mise init
│   │   ├── aliases.zsh          # Aliases & fzf utility functions
│   │   ├── environment.zsh      # PATH, env vars
│   │   └── secret_env.zsh       # Secrets (not tracked)
│   ├── nvim/                    # LazyVim-based Neovim config
│   │   ├── init.lua
│   │   ├── lua/config/          # autocmds, keymaps, lazy, options
│   │   └── lua/plugins/         # Per-plugin configs
│   ├── tmux/
│   │   ├── tmux.conf
│   │   └── scripts/
│   │       ├── disk-usage.sh      # Disk usage display script
│   │       └── install-plugins.sh # Plugin installer
│   ├── wezterm/wezterm.lua
│   ├── sheldon/plugins.toml     # Zsh plugin manager config
│   ├── git/
│   │   ├── config
│   │   └── ignore               # Global gitignore (XDG standard, auto-loaded by git)
│   ├── lazygit/config.yml
│   ├── mise/config.toml         # Runtime version manager
│   ├── ssh/
│   │   └── config.base          # SSH base config (loaded via Include in ~/.ssh/config)
│   ├── zk/                      # Zettelkasten note config & templates
│   ├── raycast/script_commands/ # Raycast script commands
│   └── agent-deck/              # tmux dashboard for parallel AI agents (poller + fzf UI)
├── .agents/
│   ├── .gitignore               # Ignores the global skills lock
│   └── skills/                  # Shared Agent Skills (Claude Code / Codex / OpenCode)
├── .claude/
│   ├── .gitignore               # Allowlist for tracked Claude Code files
│   ├── CLAUDE.md                # Shared AI instructions (source of truth for all tools)
│   ├── settings.json            # Hooks, status line, attribution, preferences
│   ├── agents/                  # Custom agents
│   ├── commands/                # Slash commands
│   ├── contexts/                # Context profiles (dev, research, review)
│   ├── skills/                  # Claude Code-specific skills and links to shared skills
│   └── scripts/                 # Hook scripts (notification, logging)
├── .codex/
│   ├── .gitignore               # Allowlist for tracked Codex files
│   ├── AGENTS.md                → symlink → ../.claude/CLAUDE.md
│   ├── agents/                  # Named code review subagents
│   ├── config.toml              # User-level Codex configuration
│   ├── hooks.json               # Codex hook definitions
│   ├── keybindings.json         # Codex app keybindings
│   ├── rules/                   # Sandbox command rules
│   └── scripts/                 # Custom Codex hook scripts
├── homebrew/
│   ├── Brewfile                 # Homebrew package list
│   └── install.sh / dump.sh     # Install / dump packages
├── vscode/
│   ├── settings.json            # VS Code / Cursor settings
│   ├── keybindings.json         # Keybindings
│   ├── extensions               # Extension list
│   ├── link.sh                  # Symlink settings
│   └── install.sh / dump.sh     # Install / dump extensions
├── skills-lock.json             # External skills installed with bunx skills (source, commit, hash)
├── link_dotfiles.sh             # Symlink dotfiles to $HOME
├── sync_claude_skills.sh        # Link shared skills into .claude/skills
└── Makefile                     # Upstream remote sync operations
```

## Setup

  ```bash
  # Stop Codex before the first run so ~/.codex can be migrated safely.
  ./link_dotfiles.sh                  # Symlink dotfiles to $HOME (also runs sync_claude_skills.sh)
  bunx skills install                 # Install external skills recorded in skills-lock.json
  ./sync_claude_skills.sh             # Link the installed skills into .claude/skills
  ./homebrew/install.sh               # Install Homebrew packages
  ./vscode/link.sh                    # Symlink VS Code/Cursor settings
  ./.config/tmux/scripts/install-plugins.sh   # Install tmux plugins
  ```

## Symlink Structure

[link_dotfiles.sh](link_dotfiles.sh#L142-L170) links managed paths into `$HOME`, so they act as global configs. Codex keeps a real directory for runtime state and links selected configuration files and directories back to this repository.

  ```text
  $HOME/
  ├── .markdownlint.yaml → dotfiles/.markdownlint.yaml
  ├── .zshrc             → dotfiles/.zshrc
  ├── .zshenv            → dotfiles/.zshenv
  ├── .config/           → dotfiles/.config/   # = ~/.config/ (XDG_CONFIG_HOME)
  │   └── opencode/
  │       └── AGENTS.md  → ../../.claude/CLAUDE.md
  ├── .agents/           → dotfiles/.agents/
  ├── .claude/           → dotfiles/.claude/
  │   ├── CLAUDE.md                            # Shared AI instructions
  │   └── skills/                              # Real directory: local skills and individual links
  └── .codex/                                  # Real directory
      ├── config.toml      → dotfiles/.codex/config.toml
      ├── hooks.json       → dotfiles/.codex/hooks.json
      ├── keybindings.json → dotfiles/.codex/keybindings.json
      ├── AGENTS.md        → dotfiles/.codex/AGENTS.md
      ├── agents/          → dotfiles/.codex/agents/
      ├── rules/           → dotfiles/.codex/rules/
      ├── scripts/         → dotfiles/.codex/scripts/
      └── ...                                  # Auth, sessions, caches, and other runtime state
  ```

Within the repository, the [Codex instruction link](.codex/AGENTS.md) also points to [CLAUDE.md](.claude/CLAUDE.md#L1-L59), so Claude Code, Codex, and OpenCode share the same instruction source.

## Terminal

zsh + tmux on WezTerm.

## Color Theme

Catppuccin Frappe across all tools (Neovim, tmux, WezTerm).

## Neovim Plugins

[LazyVim](https://github.com/LazyVim/LazyVim) base. Respect LazyVim and extras defaults; only add files under `lua/plugins/` when customization is needed.

- `catppuccin.lua`
  - catppuccin/nvim - Color scheme
  - LazyVim/LazyVim - Colorscheme setting
- `intelephense.lua`
  - neovim/nvim-lspconfig - PHP LSP (intelephense)
- `lualine.lua`
  - nvim-lualine/lualine.nvim - Full path in statusline
- `markdown.lua`
  - MeanderingProgrammer/render-markdown.nvim - In-buffer markdown rendering
- `minuet.lua`
  - milanglacier/minuet-ai.nvim - AI code completion (Ollama)
- `neotest-phpunit.lua`
  - nvim-neotest/neotest - PHPUnit test runner with Docker/Podman support
- `snacks.lua`
  - folke/snacks.nvim - Picker config, image disabled
- `swift.lua`
  - neovim/nvim-lspconfig - Swift/sourcekit LSP
  - nvim-treesitter/nvim-treesitter - Swift treesitter
  - stevearc/conform.nvim - swiftformat
  - mfussenegger/nvim-lint - swiftlint
- `zk-nvim.lua`
  - zk-org/zk-nvim - Zettelkasten note management

## AI Coding Agents

### Attribution

Never add attribution footers (e.g., "Generated with Claude Code") to any output — commits, PRs, MRs, comments, or any other artifacts.

### MCP Servers

| Tool | Global config location | Config shape |
| ------ | ---------- | ------------- |
| `Claude Code` | `~/.claude.json` | `mcpServers` in JSON |
| `Codex` | `~/.codex/config.toml` | `[mcp_servers.<name>]` in TOML |
| `OpenCode` | `~/.config/opencode/opencode.json` | `mcp` in JSON / JSONC |

### Code Review Agents

Use `$code-review` in Codex or `/code-review` in Claude Code to run the [shared review workflow](.agents/skills/code-review/SKILL.md).
Keep this list in sync with the [Claude Code definitions](.claude/agents/) and [Codex definitions](.codex/agents/).

| Agent | Description |
| ------ | ------------- |
| `review-architecture` | Layer violations, dependency direction |
| `review-guidelines` | Project rules, conventions compliance |
| `review-security` | Vulnerability patterns |
| `review-code-quality` | Function size, error handling, dead code |
| `review-performance` | Algorithms, caching, query optimization |
| `review-readability` | Complex logic, naming |
| `review-license` | License compatibility for new deps |

### Skills

<https://code.claude.com/docs/en/skills>

`.claude/skills/.gitignore` is an allowlist: it ignores everything and lists only the tracked skills. When adding a skill directory under `.claude/skills/`, also add `!<name>/` and `!<name>/**` to that file; otherwise git ignores the new skill.

| Skill | Description |
| ------ | ------------- |
| `/ast-grep` | Search code using AST patterns and structural rules |
| `/code-review` | Review GitLab MRs, GitHub PRs, commits, or diffs |
| `/commit-staged` | Create a Conventional Commits message from staged changes |
| `/explain-schema` | Explain database tables and relationships with a diagram |
| `/find-skills` | Discover and install agent skills |
| `/get-session-file` | Get the file path of a Claude Code session by session ID |
| `/get-session-info` | Look up Claude Code session info by session ID, cwd, or status |
| `/markdown-writing-style` | Apply markdown formatting rules when writing or editing markdown content |
| `/open-pr` | Create GitLab MR or GitHub PR interactively |
| `/orca-cli` | Manage Orca worktrees, terminals, automations, and browser |
| `/orca-linear` | Manage Linear tickets through the Orca CLI |
| `/orchestration` | Coordinate Orca worker agents and collect results |
| `/setup-environment` | Set up or change development environments using mise and uv |
| `/shellcheck-configuration` | Configure ShellCheck and improve shell script quality |
| `/update-commit-message` | Regenerate commit message via rebase |
| `/v` | Neovim environment guide |

### Contexts

<https://code.claude.com/docs/en/cli-reference#cli-flags>

| Context | Description |
| ------ | ------------- |
| `dev` | Active development — implementation, coding |
| `research` | Exploration — understanding before acting |
| `review` | Code review — quality, security, maintainability |
