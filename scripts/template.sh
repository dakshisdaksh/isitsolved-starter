#!/bin/sh
# Print a Lean file to start a proof of an atlas conjecture: ./scripts/template.sh "ErdosProblems/3#Erdos3.erdos_3"
id="${1:?usage: template.sh <conjecture id>}"
curl -s "https://isitsolved.com/api/lean/template?conjecture=$(python3 -c 'import sys,urllib.parse; print(urllib.parse.quote(sys.argv[1]))' "$id")" | python3 -c 'import json,sys; print(json.load(sys.stdin)["template"])'
