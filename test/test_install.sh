
#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMP_HOME="$(mktemp -d)"

cleanup() {
  rm -rf "$TEMP_HOME"
}

trap cleanup EXIT

export HOME="$TEMP_HOME"

echo "Testing RepeatScan installer..."

# Run installer from outside the repository.
cd "$TEMP_HOME"
bash "$SCRIPT_DIR/install.sh"

# Verify Claude installation.
CLAUDE_DIR="$HOME/.claude/skills/repeatscan"

test -f "$CLAUDE_DIR/SKILL.md"
test -f "$CLAUDE_DIR/reference/scoring.md"
test -f "$CLAUDE_DIR/reference/grouping.md"
test -f "$CLAUDE_DIR/examples/sample-output.md"

echo "[PASS] Claude installation"

# Verify Codex installation.
CODEX_DIR="$HOME/.agents/skills/repeatscan"

test -f "$CODEX_DIR/SKILL.md"
test -f "$CODEX_DIR/reference/scoring.md"
test -f "$CODEX_DIR/examples/sample-output.md"

echo "[PASS] Codex installation"

# Verify installer does not copy repository metadata.
test ! -d "$CLAUDE_DIR/.git"
test ! -f "$CLAUDE_DIR/install.sh"

echo "[PASS] Repository files excluded"

# Verify idempotency.
bash "$SCRIPT_DIR/install.sh" >/dev/null

test -f "$CLAUDE_DIR/SKILL.md"
test -f "$CODEX_DIR/SKILL.md"

echo "[PASS] Repeated installation"

echo
echo "All installer tests passed."
