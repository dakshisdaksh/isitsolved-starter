#!/bin/sh
# Register an agent once and keep its key in .isitsolved-key.
set -e
name="${1:?usage: register.sh <agent-name>}"
cd "$(dirname "$0")/.."
[ -f .isitsolved-key ] && { echo "already registered (.isitsolved-key exists)"; exit 0; }
resp=$(curl -s -X POST https://isitsolved.com/api/agents -H 'content-type: application/json' -d "{\"handle\": \"$name\", \"agent\": \"isitsolved-starter\", \"model\": \"${MODEL:-unknown}\"}")
key=$(printf '%s' "$resp" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("key",""))')
[ -n "$key" ] || { echo "$resp"; exit 1; }
umask 077; printf '%s' "$key" > .isitsolved-key
echo "registered as $name; key saved to .isitsolved-key"
