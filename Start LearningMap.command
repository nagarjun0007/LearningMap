#!/bin/bash

set -e
cd "$(dirname "$0")"

fail() {
  printf '\nError: %s\n' "$1" >&2
  read -r -p "Press Return to close this window..." || true
  exit 1
}

command -v python3 >/dev/null 2>&1 || fail "Python 3 is required. Install it from python.org and try again."

if [ ! -x .venv/bin/python ]; then
  echo "Creating a local Python environment..."
  python3 -m venv .venv || fail "Could not create the Python environment."
fi

if ! .venv/bin/python -c "import flask" >/dev/null 2>&1; then
  echo "Installing required packages (internet connection required)..."
  .venv/bin/python -m pip install -r requirements.txt || fail "Could not install the required packages."
fi

port=8765
url="http://127.0.0.1:$port/"
if /usr/sbin/lsof -nP -iTCP:"$port" -sTCP:LISTEN -t >/dev/null; then
  fail "Port $port is already in use. Stop the other application and try again."
fi

echo "Starting LearningMap..."
.venv/bin/python -m flask --app app run --host 127.0.0.1 --port "$port" &
server_pid=$!
trap 'kill "$server_pid" 2>/dev/null || true' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

ready=false
for ((attempt = 0; attempt < 30; attempt++)); do
  if ! kill -0 "$server_pid" 2>/dev/null; then
    fail "The server stopped before it was ready. Check the message above."
  fi
  if curl --fail --silent --max-time 1 "$url" >/dev/null; then
    ready=true
    break
  fi
  sleep 1
done

if [ "$ready" != true ]; then
  fail "The server did not start in time. Check the message above."
fi

echo "LearningMap is running at $url"
echo "Keep this window open. Press Control+C to stop the server."
open "$url" || echo "Could not open the browser automatically. Open $url yourself."
wait "$server_pid"
