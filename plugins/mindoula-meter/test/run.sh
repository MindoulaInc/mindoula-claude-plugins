#!/usr/bin/env bash
# Render the status line for every fixture. Uses a throwaway meter home with a
# fixed "today" figure, so no background scan runs and no real files are read.
set -u
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SL="$HERE/../bin/mindoula-meter-statusline"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
now=$(date +%s)
printf '{"date":"%s","cost":11.4,"computed_at":%s}\n' "$(date +%Y-%m-%d)" "$now" > "$tmp/today.json"
for f in "$HERE"/fixtures/*.json; do
  [ -n "${1:-}" ] && [[ "$f" != *"$1"* ]] && continue
  printf '\n== %s\n' "$(basename "$f" .json)"
  jq --argjson now "$now" 'if .prompt_cache._expires_in then .prompt_cache.expires_at = ($now + .prompt_cache._expires_in) else . end' "$f" \
    | MINDOULA_METER_HOME="$tmp" MINDOULA_METER_STYLE="${STYLE:-plain}" "$SL"
done
