#!/usr/bin/env bash
# Pulls the canonical skill file from the toolsnap-mcp repo (source of truth)
# and vendors it here. Run before releasing a new plugin version.
set -euo pipefail

SRC_URL="https://raw.githubusercontent.com/icosaedro-git/toolsnap-mcp/main/skills/toolsnap/SKILL.md"
DEST="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/skills/toolsnap/SKILL.md"

curl -fsSL "$SRC_URL" -o "$DEST"
echo "Synced skills/toolsnap/SKILL.md from icosaedro-git/toolsnap-mcp@main"
