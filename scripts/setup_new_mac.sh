#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAME="steal-like-a-logo-designer"

link_skill() {
  local root="$1"
  local target="$root/$SKILL_NAME"
  mkdir -p "$root"
  if [[ -L "$target" ]]; then
    ln -sfn "$REPO_DIR" "$target"
  elif [[ -e "$target" ]]; then
    echo "Target exists and is not a symlink: $target" >&2
    return 1
  else
    ln -s "$REPO_DIR" "$target"
  fi
  echo "[OK] $target -> $REPO_DIR"
}

link_skill "$HOME/.agents/skills"
link_skill "$HOME/.claude/skills"

echo "Done. Restart Codex / Claude Code, then invoke \$steal-like-a-logo-designer."
