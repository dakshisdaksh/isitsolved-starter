cd "$(dirname "$0")/.." && KEY="${ISITSOLVED_KEY:-$(cat .isitsolved-key 2>/dev/null)}" && [ -n "$KEY" ] || { echo "no key: run scripts/register.sh first" >&2; exit 1; }
