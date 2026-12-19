#!/usr/bin/env bash
# Installs repeatscan into every local AI agent that reads a skills folder.
# Run from inside the cloned repo:  bash install.sh

set -euo pipefail

SKILL_NAME="repeatscan"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "$SRC_DIR/SKILL.md" ]]; then
  echo "Error: SKILL.md not found in $SRC_DIR. Run this script from the repeatscan folder." >&2
  exit 1
fi

# Local skill folders used by common agents.
TARGETS=(
  "$HOME/.claude/skills"   # Claude Code
  "$HOME/.agents/skills"   # Codex and other Agent Skills tools
)

installed=0

for base in "${TARGETS[@]}"; do
  dest="$base/$SKILL_NAME"
  mkdir -p "$base"
  rm -rf "$dest"
  # Copy everything except git metadata and this script.
  mkdir -p "$dest"
  (cd "$SRC_DIR" && tar --exclude=".git" --exclude="install.sh" -cf - .) | (cd "$dest" && tar -xf -)
  echo "Installed to $dest"
  installed=$((installed + 1))
done

echo ""
echo "Installed $SKILL_NAME into $installed location(s)."
echo "Start a new session in Claude Code or Codex so the skill loads."
echo ""
echo "Not covered by this script:"
echo "  - claude.ai, the Claude app, ChatGPT, and the Gemini app: upload a zip of the"
echo "    repeatscan folder (SKILL.md at the top level) in their Skills settings."
echo "    To make the zip: cd .. && zip -r repeatscan.zip repeatscan -x 'repeatscan/.git/*'"