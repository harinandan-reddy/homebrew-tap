#!/usr/bin/env bash
# Usage: bump-sparkle.sh <cask-name> <appcast-url>
# Rewrites Casks/<name>.rb to the newest item in a Sparkle appcast. The appcast lists the newest release first.
# The checksum is computed by downloading the DMG, because appcasts carry a signature but no sha256. No-op if up to date.
set -euo pipefail
f=Casks/$1.rb
xml=$(curl -fsSL "$2")
ver=$(grep -m1 -oE '<sparkle:shortVersionString>[^<]+' <<<"$xml" | cut -d'>' -f2)
url=$(grep -m1 -oE 'url="[^"]+"' <<<"$xml" | cut -d'"' -f2)
old=$(sed -nE 's/^  version "(.*)"/\1/p' "$f")
[ "$old" = "$ver" ] && exit 0
sum=$(curl -fsSL "$url" | sha256sum | cut -d' ' -f1)
sed -i.bak -E "s/^  version \".*\"/  version \"$ver\"/; s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$f"
rm -f "$f.bak"
echo "$ver"
