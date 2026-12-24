#!/usr/bin/env bash
set -euo pipefail
url="${PAGE_URL:-https://ahaslides.com/platform-policy/}"
core="${CORE_FILE:-CORE.md}"
repo_v=$(sed -n 's/^- \*\*Version:\*\* *//p' "$core" | head -1 | tr -d '[:space:]')
[ -n "$repo_v" ] || { echo "Cannot read the version from $core"; exit 1; }
page_v=$(curl -fsSL --retry 3 --retry-delay 5 --retry-all-errors "$url" 2>/dev/null \
  | sed 's/<[^>]*>//g' | grep -oE 'Version [0-9][0-9.]*, effective' | head -1 \
  | sed -E 's/^Version ([0-9.]+),.*/\1/' || true)
if [ -z "$page_v" ]; then
  echo "Cannot read the version from $url (no 'Version X, effective' text). $core says $repo_v."
  exit 1
fi
if [ "$repo_v" != "$page_v" ]; then
  echo "Public page says version $page_v but $core says $repo_v."
  exit 1
fi
echo "Public page and $core both say version $repo_v."
