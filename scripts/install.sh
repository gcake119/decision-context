#!/usr/bin/env sh
set -eu

REPO_URL="https://github.com/gcake119/decision-context.git"
SKILL_NAME="decision-context"
INSTALL_ROOT="${CODEX_HOME:-"$HOME/.codex"}/skills"
INSTALL_PATH="$INSTALL_ROOT/$SKILL_NAME"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

tmp_dir="$(mktemp -d)"
cleanup() {
  rm -rf "$tmp_dir"
}
trap cleanup EXIT INT TERM

echo "Installing Decision Context skill..."
echo "Install root: $INSTALL_ROOT"

if command -v git >/dev/null 2>&1; then
  git clone --depth 1 "$REPO_URL" "$tmp_dir/repo" >/dev/null 2>&1
else
  echo "Error: git is required for this installer." >&2
  exit 1
fi

mkdir -p "$INSTALL_ROOT"

if [ -e "$INSTALL_PATH" ]; then
  backup_path="$INSTALL_ROOT/${SKILL_NAME}.backup-${TIMESTAMP}"
  mv "$INSTALL_PATH" "$backup_path"
  echo "Existing installation backed up to: $backup_path"
fi

cp -R "$tmp_dir/repo/skills/$SKILL_NAME" "$INSTALL_PATH"

echo "Installed: $INSTALL_PATH/SKILL.md"
echo "Repository files were not modified."
echo "Optional templates are available in the repository under templates/."
