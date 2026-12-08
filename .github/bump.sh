#!/usr/bin/env bash
# Usage: bump.sh <formula-name> <owner/repo>
# Rewrites Formula/<name>.rb (or Casks/<name>.rb, using the asset digest) to the latest GitHub release. Release assets named in a
# *.sha256 file (or a combined SHA256SUMS) must match the file names in the formula URLs. No-op if up to date.
set -euo pipefail
f=Formula/$1.rb repo=$2
tag=$(gh release view --repo "$repo" --json tagName --jq .tagName)
ver=${tag#v}
if [ -f "Casks/$1.rb" ]; then
  # Cask with a single release asset: take its sha256 from the GitHub asset digest.
  f=Casks/$1.rb
  old=$(sed -nE 's/^  version "(.*)"/\1/p' "$f")
  [ "$old" = "$ver" ] && exit 0
  if grep -q '^  sha256 arm:' "$f"; then
    # Two-arch cask: resolve the exact asset name for each arch from the cask's url and arch lines, then use its digest.
    base=$(sed -nE 's|^  url ".*/([^/"]+)".*|\1|p' "$f")
    arm=$(sed -nE 's/^  arch arm: "([^"]+)".*/\1/p' "$f")
    intel=$(sed -nE 's/^  arch .*intel: "([^"]+)".*/\1/p' "$f")
    dg() {
      local n=${base//'#{version}'/$ver}
      n=${n//'#{arch}'/$1}
      local d
      d=$(gh release view "$tag" --repo "$repo" --json assets --jq ".assets[] | select(.name == \"$n\") | .digest | sub(\"sha256:\";\"\")")
      [ -n "$d" ] || { echo "no digest for release asset $n" >&2; exit 1; }
      echo "$d"
    }
    arm_sum=$(dg "$arm")
    intel_sum=$(dg "$intel")
    sed -i.bak -E "s/^  version \".*\"/  version \"$ver\"/; s/^(  sha256 arm: +)\".*\"/\1\"$arm_sum\"/; s/^( +intel: +)\".*\"/\1\"$intel_sum\"/" "$f"
    rm -f "$f.bak"
    echo "$ver"
    exit 0
  fi
  # Pick the asset whose name matches the cask url, since releases may also ship zips, blockmaps or update manifests.
  n=$(sed -nE 's|^  url ".*/([^/"]+)".*|\1|p' "$f")
  n=${n//'#{version}'/$ver}
  sum=$(gh release view "$tag" --repo "$repo" --json assets --jq ".assets[] | select(.name == \"$n\") | .digest | sub(\"sha256:\";\"\")")
  [ -n "$sum" ] || { echo "no digest for release asset $n" >&2; exit 1; }
  sed -i.bak -E "s/^  version \".*\"/  version \"$ver\"/; s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$f"
  rm -f "$f.bak"
  echo "$ver"
  exit 0
fi
old=$(grep -oE 'v[0-9]+\.[0-9]+\.[0-9]+' "$f" | head -1)
old=${old#v}
[ "$old" = "$ver" ] && exit 0
tmp=$(mktemp -d)
gh release download "$tag" --repo "$repo" -p '*.sha256' -p 'SHA256SUMS' -p 'SHA256SUMS.txt' -D "$tmp"
sed -i.bak "s/${old//./\\.}/$ver/g" "$f"
cat "$tmp"/* | while read -r sum name; do
  [ -n "$name" ] || continue
  sed -i.bak "/$name/{n;s/sha256 \".*\"/sha256 \"$sum\"/;}" "$f"
done
rm -f "$f.bak"
echo "$ver"
