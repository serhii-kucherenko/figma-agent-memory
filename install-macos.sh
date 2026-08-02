#!/usr/bin/env bash
# Figma Agent Memory - macOS installer.
# Installs Espanso, links this repo's config, and starts it.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/Library/Application Support/espanso/match"

command -v brew >/dev/null || { echo "Homebrew required: https://brew.sh"; exit 1; }

brew list --cask espanso >/dev/null 2>&1 || brew install --cask espanso
espanso service register 2>/dev/null || true

mkdir -p "$DEST"
ln -sf "$REPO/espanso/figma.yml" "$DEST/figma.yml"   # symlink: edit the repo, config updates

espanso start 2>/dev/null || espanso restart

echo
echo "Linked $REPO/espanso/figma.yml -> $DEST/figma.yml"
echo "One manual step: System Settings > Privacy & Security > Accessibility -> turn on Espanso."
echo "Then type  ;fig  in any app to test."
