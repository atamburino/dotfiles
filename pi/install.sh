#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_PI_AGENT="$SCRIPT_DIR/agent"
TARGET_PI_AGENT="$HOME/.pi/agent"
TARGET_PI_NPM="$TARGET_PI_AGENT/npm"

mkdir -p "$TARGET_PI_AGENT" "$TARGET_PI_NPM"

link_dotfile() {
  local src="$1"
  local dst="$2"

  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "OK (already linked): $dst"
    return
  fi

  if [ -e "$dst" ] || [ -L "$dst" ]; then
    echo "Backing up existing $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi

  ln -s "$src" "$dst"
  echo "Linked: $dst -> $src"
}

link_dotfile "$REPO_PI_AGENT/settings.json" "$TARGET_PI_AGENT/settings.json"
link_dotfile "$REPO_PI_AGENT/mcp.json" "$TARGET_PI_AGENT/mcp.json"
link_dotfile "$REPO_PI_AGENT/npm/package.json" "$TARGET_PI_NPM/package.json"

if command -v npm >/dev/null 2>&1; then
  echo "Installing Pi npm packages in $TARGET_PI_NPM..."
  npm install --prefix "$TARGET_PI_NPM"
else
  echo "Warning: npm not found on PATH; run 'npm install --prefix $TARGET_PI_NPM' after installing Node.js." >&2
fi

echo
echo "Done! Run 'pi' and log in to your providers (auth.json is intentionally not tracked in dotfiles)."
