#!/usr/bin/env bash
# Validate every recipe with the installed CLI. Exit 1 if any file is rejected.
set -uo pipefail
cd "$(dirname "$0")/.."

command -v miramarket-cli >/dev/null || { echo "miramarket-cli not found: npm install -g @miramarket/cli" >&2; exit 1; }

fail=0
for file in recipes/*/strategy.json; do
  if out="$(miramarket-cli validate "$file" --json 2>&1)"; then
    printf '%-48s ok\n' "$file"
  else
    printf '%-48s FAILED\n' "$file"
    printf '%s\n' "$out" | python3 -c 'import json,sys
try:
    d=json.load(sys.stdin)
    [print("   -", e.get("message")) for e in d.get("errors",[])]
except Exception:
    print("   ", sys.stdin.read()[:200])' 2>/dev/null || printf '%s\n' "$out" | head -3
    fail=1
  fi
done
exit "$fail"
