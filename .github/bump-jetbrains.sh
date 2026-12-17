#!/usr/bin/env bash
# Usage: bump-jetbrains.sh <cask-name> <version.txt url>
# Rewrites Casks/<name>.rb to the version named by a JetBrains download.jetbrains.com version.txt pointer.
# The cask has one url with #{version} and #{arch}, and `sha256 arm:/intel:`. Each arch's url is built from that
# template and its checksum read from the sibling <url>.sha256 file JetBrains publishes. No-op if up to date.
set -euo pipefail
f=Casks/$1.rb

new=$(curl -fsSL "$2" | tr -d '[:space:]')
[[ $new =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "unexpected version from $2: $new" >&2; exit 1; }
old=$(sed -nE 's/^  version "(.*)"/\1/p' "$f")
[ "$old" = "$new" ] && exit 0

template=$(sed -nE 's/^  url "([^"]+)"/\1/p' "$f")
arm=$(sed -nE 's/^  arch arm: "([^"]+)".*/\1/p' "$f")
intel=$(sed -nE 's/^  arch .*intel: "([^"]+)".*/\1/p' "$f")

sum() {
  local url=${template//\#\{version\}/$new} s
  url=${url//\#\{arch\}/$1}
  s=$(curl -fsSL "$url.sha256" | cut -d' ' -f1)
  [[ $s =~ ^[0-9a-f]{64}$ ]] || { echo "bad checksum for $url: $s" >&2; exit 1; }
  echo "$s"
}
arm_sum=$(sum "$arm")
intel_sum=$(sum "$intel")

sed -i.bak -E "s/^  version \".*\"/  version \"$new\"/; s/^(  sha256 arm: +)\".*\"/\1\"$arm_sum\"/; s/^( +intel: +)\".*\"/\1\"$intel_sum\"/" "$f"
rm -f "$f.bak"
echo "$new"
