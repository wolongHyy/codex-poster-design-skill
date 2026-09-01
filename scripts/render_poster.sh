#!/usr/bin/env bash
# Codex poster-design - cross-platform render launcher for Linux/macOS.
# Usage:  bash render_poster.sh <input.html> <output.png> <width> <height>
set -e
cd "$(dirname "$0")/.."
INPUT="$1"; OUT="$2"; WIDTH="${3:-1773}"; HEIGHT="${4:-2364}"
if [ -z "$INPUT" ] || [ -z "$OUT" ]; then
  echo "Usage: bash render_poster.sh <input.html> <output.png> [width] [height]"
  echo "Defaults: 1773x2364 (customize to your template)."
  exit 1
fi
NODE_PATH="${NODE_PATH:-$HOME/.codex_uitest/node_modules}" node scripts/render_poster.js "$INPUT" "$OUT" "$WIDTH" "$HEIGHT"
