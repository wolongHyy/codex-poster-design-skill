#!/usr/bin/env bash
# Codex poster-design - macOS double-clickable launcher.
DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$DIR"
chmod +x render_poster.sh render_poster.command 2>/dev/null || true
bash scripts/render_poster.sh "$@"
echo ""
read -rp "Done. Press Enter to close..."
