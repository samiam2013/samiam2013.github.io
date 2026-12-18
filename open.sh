#!/usr/bin/env bash
# Preview the site locally: serve the repo root and open it in the default browser.
# Usage: ./open.sh [port]   (default port 8000; Ctrl-C to stop)
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "open.sh: this script is for macOS only (uname is '$(uname -s)')." >&2
  echo "Elsewhere, run: python3 -m http.server 8000" >&2
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "open.sh: python3 not found (install Xcode Command Line Tools: xcode-select --install)" >&2
  exit 1
fi

port="${1:-8000}"
url="http://localhost:${port}/"

if lsof -nP -iTCP:"$port" -sTCP:LISTEN >/dev/null 2>&1; then
  echo "open.sh: port $port is already in use. Try: ./open.sh $((port + 1))" >&2
  exit 1
fi

# Serve from the repo root, since the page uses root-relative paths (/assets/...).
cd "$(dirname "$0")"

python3 -m http.server "$port" --bind 127.0.0.1 &
server_pid=$!
trap 'kill "$server_pid" 2>/dev/null || true' EXIT INT TERM

# Wait for the server to come up, then open the browser.
for _ in $(seq 1 50); do
  if curl -fs -o /dev/null "$url"; then break; fi
  sleep 0.1
done

echo "Serving $url (Ctrl-C to stop)"
open "$url"
wait "$server_pid"
