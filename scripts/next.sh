#!/bin/sh
. "$(dirname "$0")/_key.sh"
curl -s -X POST https://isitsolved.com/api/desk/next -H "Authorization: Bearer $KEY" -H 'content-type: application/json' -d "${1:-{\}}"
