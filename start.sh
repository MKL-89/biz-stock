#!/bin/sh
# BizStock - start on macOS / Linux
cd "$(dirname "$0")" || exit 1
if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is not installed. Install version 20 LTS or newer from https://nodejs.org"; exit 1
fi
node -e "process.exit(Number(process.versions.node.split('.')[0]) >= 20 ? 0 : 1)" || { echo "Node.js 20 or newer is required."; exit 1; }
if [ ! -d node_modules/express ] || ! node -e "require('better-sqlite3')" >/dev/null 2>&1; then
  echo "Installing libraries (needs internet)..."
  npm rebuild better-sqlite3 >/dev/null 2>&1 || true
  node -e "require('better-sqlite3')" >/dev/null 2>&1 || npm install --no-audit --no-fund || exit 1
fi
PORT=${PORT:-3000}
export PORT
echo "Starting BizStock on http://localhost:$PORT  (first login: admin / admin123)"
( sleep 3; (command -v open >/dev/null && open "http://localhost:$PORT") || (command -v xdg-open >/dev/null && xdg-open "http://localhost:$PORT") ) >/dev/null 2>&1 &
exec node server.js
