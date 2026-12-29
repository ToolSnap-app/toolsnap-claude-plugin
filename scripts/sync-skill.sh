#!/usr/bin/env bash
# Pulls the canonical skill file from the toolsnap-mcp repo (source of truth)
# and vendors it here. Run before releasing a new plugin version.
set -euo pipefail

SRC_URL="https://raw.githubusercontent.com/ToolSnap-app/toolsnap-mcp/main/skills/toolsnap/SKILL.md"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

curl -fsSL "$SRC_URL" -o "$ROOT/skills/toolsnap/SKILL.md"
cp "$ROOT/skills/toolsnap/SKILL.md" "$ROOT/local/skills/toolsnap/SKILL.md"
echo "Synced both copies of skills/toolsnap/SKILL.md from ToolSnap-app/toolsnap-mcp@main"
