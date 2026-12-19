
#!/usr/bin/env bash

# RepeatScan installer
# Run from the repository root: bash install.sh

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SOURCE="$REPO_ROOT/skills"
SKILL_NAME="repeatscan"

TARGETS=(
  "$HOME/.claude/skills"
  "$HOME/.agents/skills"
)

info() {
  printf '[INFO] %s\n' "$1"
}

success() {
  printf '[OK] %s\n' "$1"
}

error() {
  printf '[ERROR] %s\n' "$1" >&2
  exit 1
}

# Validate the actual skill location.
[[ -d "$SKILL_SOURCE" ]] ||
  error "Skill directory not found: $SKILL_SOURCE"

[[ -f "$SKILL_SOURCE/SKILL.md" ]] ||
  error "SKILL.md not found inside skills/"

install_skill() {
  local base="$1"
  local destination="$base/$SKILL_NAME"

  mkdir -p "$base"
  mkdir -p "$destination"

  # Copy the skill, including references and examples.
  cp -R "$SKILL_SOURCE/." "$destination/"

  # Verify the installation.
  [[ -f "$destination/SKILL.md" ]] ||
    error "Installation verification failed: $destination"

  success "Installed to $destination"
}

main() {
  info "Installing RepeatScan..."

  for target in "${TARGETS[@]}"; do
    install_skill "$target"
  done

  echo
  success "RepeatScan installation complete."
  echo
  echo "Supported destinations:"
  echo "  - Claude Code: ~/.claude/skills/repeatscan"
  echo "  - Codex:       ~/.agents/skills/repeatscan"
  echo
  echo "Start a new session to load the skill."
}

main "$@"
