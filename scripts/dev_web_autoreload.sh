#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
FLUTTER_BIN="${FLUTTER_BIN:-/Users/chunguchama/flutter-sdk/bin/flutter}"
HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-7357}"
WATCH_INTERVAL="${WATCH_INTERVAL:-1}"
FIFO_DIR="$(mktemp -d)"
CMD_FIFO="$FIFO_DIR/flutter_cmd"

snapshot() {
  local watch_dirs=()

  for dir in lib web test; do
    if [[ -d "$ROOT_DIR/$dir" ]]; then
      watch_dirs+=("$ROOT_DIR/$dir")
    fi
  done

  if [[ "${#watch_dirs[@]}" -eq 0 ]]; then
    return 0
  fi

  find "${watch_dirs[@]}" -type f \
    \( -name '*.dart' -o -name '*.html' -o -name '*.css' -o -name '*.js' -o -name '*.json' -o -name '*.yaml' -o -name '*.yml' \) \
    -print0 2>/dev/null \
    | xargs -0 stat -f '%m %N' 2>/dev/null \
    | sort
}

cleanup() {
  if [[ -n "${KEEPALIVE_PID:-}" ]] && kill -0 "$KEEPALIVE_PID" 2>/dev/null; then
    kill "$KEEPALIVE_PID" 2>/dev/null || true
  fi

  if [[ -n "${FLUTTER_PID:-}" ]] && kill -0 "$FLUTTER_PID" 2>/dev/null; then
    kill "$FLUTTER_PID" 2>/dev/null || true
    wait "$FLUTTER_PID" 2>/dev/null || true
  fi

  rm -rf "$FIFO_DIR"
}

cd "$ROOT_DIR"

trap cleanup EXIT INT TERM

mkfifo "$CMD_FIFO"
tail -f /dev/null > "$CMD_FIFO" &
KEEPALIVE_PID=$!

"$FLUTTER_BIN" run -d web-server --web-hostname "$HOST" --web-port "$PORT" < "$CMD_FIFO" &
FLUTTER_PID=$!

last_snapshot="$(snapshot)"

while kill -0 "$FLUTTER_PID" 2>/dev/null; do
  sleep "$WATCH_INTERVAL"
  current_snapshot="$(snapshot)"

  if [[ "$current_snapshot" != "$last_snapshot" ]]; then
    printf 'r\n' > "$CMD_FIFO" || true
    last_snapshot="$current_snapshot"
  fi
done

wait "$FLUTTER_PID"
