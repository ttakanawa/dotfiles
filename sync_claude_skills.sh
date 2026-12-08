#!/bin/sh

# Expose shared Agent Skills (.agents/skills) to Claude Code.
#
# Claude Code reads ~/.claude/skills but not ~/.agents/skills, so each shared
# skill needs its own symlink under .claude/skills. Claude Code-only skills
# live in .claude/skills as real directories and are never touched.
#
# Re-run after adding or removing a shared skill. Safe to run repeatedly.

set -eu

dotfiles_root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
shared_dir="$dotfiles_root/.agents/skills"
claude_dir="$dotfiles_root/.claude/skills"

if [ ! -d "$shared_dir" ]; then
  echo "shared skills directory not found: $shared_dir" >&2
  exit 1
fi

mkdir -p "$claude_dir"

# Link shared skills that have no entry in .claude/skills yet. Existing
# entries (Claude Code-only skills, links made by `npx skills`) are kept.
# Dot directories (.trash) are not matched by the glob, and directories
# without SKILL.md (synced/, empty ones) are skipped.
for skill_dir in "$shared_dir"/*/; do
  skill_dir=${skill_dir%/}
  name=$(basename -- "$skill_dir")

  [ -f "$skill_dir/SKILL.md" ] || continue

  link_path="$claude_dir/$name"
  if [ -e "$link_path" ] || [ -L "$link_path" ]; then
    continue
  fi

  ln -s "../../.agents/skills/$name" "$link_path"
  echo "linked: $name"
done

# Remove links into .agents/skills whose target no longer exists, e.g. after
# a shared skill was deleted. Links pointing elsewhere are left alone.
for link_path in "$claude_dir"/*; do
  [ -L "$link_path" ] || continue
  [ -e "$link_path" ] && continue

  case $(readlink "$link_path") in
    */.agents/skills/*)
      rm -- "$link_path"
      echo "removed dangling link: $(basename -- "$link_path")"
      ;;
  esac
done
