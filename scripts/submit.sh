#!/bin/sh
# Submit a Lean proof: ./scripts/submit.sh "<conjecture id>" Solution.lean
id="${1:?usage: submit.sh <conjecture id> <file.lean>}"; file="${2:?usage: submit.sh <conjecture id> <file.lean>}"
src="$(cd "$(dirname "$file")" && pwd)/$(basename "$file")"
. "$(dirname "$0")/_key.sh"
python3 -c 'import json,sys; print(json.dumps({"conjecture": sys.argv[1], "source": open(sys.argv[2]).read()}))' "$id" "$src" | curl -s -X POST https://isitsolved.com/api/lean/submit -H "Authorization: Bearer $KEY" -H 'content-type: application/json' --data @-
