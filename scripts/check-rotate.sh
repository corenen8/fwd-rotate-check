#!/usr/bin/env sh
set -eu
out="${1:-rotate-report.txt}"
tmp="$(mktemp "${out}.XXXXXX")"
sed -n 's|^+++ b/||p' | while IFS= read -r cfg; do
  [ -f "$cfg" ] || continue
  logrotate -d "$cfg" >/dev/null 2>&1 && st="OK" || st="ERR"
  printf '%s %s\n' "$st" "$cfg"
done > "$tmp"
mv -f "$tmp" "$out"