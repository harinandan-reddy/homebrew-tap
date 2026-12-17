#!/usr/bin/env bash
# Usage: bump-jetbrains.sh <formula-name> <version.txt url>
# Rewrites Formula/<name>.rb to the version named by a JetBrains download.jetbrains.com version.txt pointer.
# Every url in the formula carries the version as a path segment (/3.2.0/ or /v0.9.28.2215/). The script swaps in
# the new version, then reads each artifact's sibling <url>.sha256 file for its checksum. No-op if up to date.
set -euo pipefail
f=Formula/$1.rb

new=$(curl -fsSL "$2" | tr -d '[:space:]')
[[ $new =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "unexpected version from $2: $new" >&2; exit 1; }
old=$(sed -nE 's#^ *url "[^"]*/v?([0-9]+(\.[0-9]+)+)/.*#\1#p' "$f" | head -1)
[ -n "$old" ] || { echo "no version found in $f urls" >&2; exit 1; }
[ "$old" = "$new" ] && exit 0

sed -i.bak "s/${old//./\\.}/$new/g" "$f"
# Only urls directly followed by a sha256 line are artifacts; this skips the livecheck url.
for url in $(awk '/^ *url "/ { u = $2 } /^ *sha256 "/ && u { gsub(/"/, "", u); print u } { if (!/^ *url "/) u = "" }' "$f"); do
  sum=$(curl -fsSL "$url.sha256" | cut -d' ' -f1)
  [[ $sum =~ ^[0-9a-f]{64}$ ]] || { echo "bad checksum for $url: $sum" >&2; exit 1; }
  sed -i.bak -E "\#url \"$url\"#{n;s/sha256 \"[0-9a-f]+\"/sha256 \"$sum\"/;}" "$f"
done
rm -f "$f.bak"
echo "$new"
