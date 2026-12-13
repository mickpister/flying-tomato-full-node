#!/usr/bin/env bash
# Flying Tomato Linux (Ubuntu / Debian) Desktop Launcher (v0.01).
# Starts the full node + in-process encrypted GUI IPC control server (127.0.0.1 only, 0600 session token)
# and opens a dedicated application window (Chromium/Chrome --app mode or default desktop browser).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE="${TOMATO_NETWORK:-live}"
DATA_DIR="${TOMATO_DATA:-${XDG_DATA_HOME:-$HOME/.local/share}/flying-tomato-node}"
if [ "$MODE" = "testnet" ] && [ -z "${TOMATO_DATA:-}" ]; then
  DATA_DIR="${DATA_DIR}/testnet"
fi
GUI_PORT="${TOMATO_GUI_PORT:-7788}"

if [ ! -f "$SCRIPT_DIR/gui/gui-server.mjs" ] || [ ! -f "$SCRIPT_DIR/gui/index.html" ]; then
  echo "Flying Tomato GUI is not installed (headless server mode). Run 'node server.mjs' instead." >&2
  exit 1
fi

mkdir -p "$DATA_DIR"
chmod 700 "$DATA_DIR"

export TOMATO_DATA="$DATA_DIR"
export TOMATO_NETWORK="$MODE"
export TOMATO_GUI="1"
export TOMATO_GUI_PORT="$GUI_PORT"

echo "Starting Flying Tomato v0.01 Linux Desktop Node + Encrypted GUI on http://127.0.0.1:${GUI_PORT} ..."
node "$SCRIPT_DIR/gui/gui-server.mjs" &
GUI_PID=$!
trap 'kill "$GUI_PID" 2>/dev/null || true' EXIT INT TERM

# Wait up to 8s for 0600 gui-session.json
SESSION_FILE="$DATA_DIR/gui-session.json"
for _ in $(seq 1 40); do
  if [ -f "$SESSION_FILE" ]; then break; fi
  sleep 0.2
done

TOK="$(node -e 'const fs=require("fs");try{console.log(JSON.parse(fs.readFileSync(process.argv[1],"utf8")).token||"")}catch{}' "$SESSION_FILE")"
URL="http://127.0.0.1:${GUI_PORT}/#ft-session=${TOK}"
if [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
  for browser in google-chrome chromium chromium-browser brave-browser; do
    if command -v "$browser" >/dev/null 2>&1; then
      "$browser" --app="$URL" --class="FlyingTomato" >/dev/null 2>&1 &
      wait "$GUI_PID"
      exit 0
    fi
  done
  if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$URL" >/dev/null 2>&1 &
  fi
fi

wait "$GUI_PID"
