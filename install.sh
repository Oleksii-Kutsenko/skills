#!/usr/bin/env bash
# Run once per laptop. Then git runs it after every pull and commit.
set -euo pipefail

repo="$HOME/.agents/skills"
claude="$HOME/.claude"

link() {  # link <source> <destination>
  if [ "$2" -ef "$1" ]; then return; fi
  if [ -e "$2" ] || [ -L "$2" ]; then echo "Skipped, already exists: $2"; return; fi
  ln -s "$1" "$2"
  echo "Linked: $2"
}

mkdir -p "$HOME/.config/zed" "$claude/skills"

# Zed reads skills from the repo directly, so it only needs the rules.
link "$repo/AGENTS.md" "$HOME/.config/zed/AGENTS.md"

# Claude: add links for new skills, remove links for deleted ones.
for skill in "$repo"/*/SKILL.md; do
  dir="$(dirname "$skill")"
  link "$dir" "$claude/skills/$(basename "$dir")"
done
for dest in "$claude/skills"/*; do
  if [ -L "$dest" ] && [ ! -e "$dest/SKILL.md" ] && [[ "$(readlink "$dest")" == "$repo"/* ]]; then
    rm "$dest"
    echo "Removed: $dest"
  fi
done

# Claude: load the rules from Zed's file.
import='@~/.config/zed/AGENTS.md'
if ! grep -qxF "$import" "$claude/CLAUDE.md" 2>/dev/null; then
  printf '\n%s\n' "$import" >> "$claude/CLAUDE.md"
  echo "Added rules to: $claude/CLAUDE.md"
fi

# Git: run this script after every pull and commit.
for hook in post-merge post-rewrite post-commit; do
  link "$repo/install.sh" "$repo/.git/hooks/$hook"
done
