#!/usr/bin/env bash
# install.sh — link this dotfiles repo's skills into ~/.claude/skills on this machine.
# Safe to re-run. Does not touch Claude Code's managed 'synced' folder.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$DOTFILES_DIR/claude/skills"
SKILLS_DST="$HOME/.claude/skills"

mkdir -p "$SKILLS_DST"

for skill in "$SKILLS_SRC"/*/; do
  [ -d "$skill" ] || continue
  name="$(basename "$skill")"
  dst="$SKILLS_DST/$name"
  if [ -L "$dst" ]; then
    rm "$dst"
  elif [ -e "$dst" ]; then
    echo "SKIP $name: $dst exists and is not a symlink (move it aside first)" >&2
    continue
  fi
  ln -s "$skill" "$dst"
  echo "linked $name -> $dst"
done

# make scripts executable
find "$SKILLS_SRC" -name '*.sh' -exec chmod +x {} + 2>/dev/null || true
echo "done."
