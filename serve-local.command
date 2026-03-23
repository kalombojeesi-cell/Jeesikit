#!/bin/zsh
set -e
cd "$(dirname "$0")"
PORT="${PORT:-4173}"
URL="http://localhost:${PORT}/index.html#dashboard"
python3 -m http.server "$PORT" >/tmp/jeesi-toolkit-pwa-local.log 2>&1 &
SERVER_PID=$!
trap 'kill $SERVER_PID >/dev/null 2>&1 || true' EXIT
sleep 1
echo "Jeesi Toolkit PWA kaynnissa: $URL"
open "$URL"
wait $SERVER_PID
