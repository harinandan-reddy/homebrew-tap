#!/usr/bin/env bash
# Usage: bump-sparkle.sh <cask-name> <appcast-url>
# Rewrites Casks/<name>.rb to the newest item in a Sparkle appcast. The appcast lists the newest release first.
# Appcasts carry a signature but no sha256. When the DMG is a GitHub release asset, the checksum comes from the digest
# GitHub shows for it; otherwise the DMG is downloaded and hashed. No-op if up to date.
# Two-arch casks (sha256 arm:/intel:) need one appcast per arch: the given URL must contain the cask's arm arch string,
# and the intel feed URL is formed by replacing it with the intel arch string.
set -euo pipefail
f=Casks/$1.rb

# Prints "<shortVersionString> <enclosure url>" for the newest item in the appcast.
item() {
  local xml
  xml=$(curl -fsSL "$1")
  echo "$(grep -m1 -oE '<sparkle:shortVersionString>[^<]+' <<<"$xml" | cut -d'>' -f2) $(grep -m1 -oE 'url="[^"]+"' <<<"$xml" | cut -d'"' -f2)"
}

sum() {
  if [[ $1 =~ ^https://github\.com/([^/]+/[^/]+)/releases/download/([^/]+)/([^/]+)$ ]]; then
    local d
    d=$(gh api "repos/${BASH_REMATCH[1]}/releases/tags/${BASH_REMATCH[2]}" --jq ".assets[] | select(.name == \"${BASH_REMATCH[3]}\") | .digest | sub(\"sha256:\";\"\")")
    [ -n "$d" ] || { echo "no digest for release asset $1" >&2; exit 1; }
    echo "$d"
  else
    curl -fsSL "$1" | sha256sum | cut -d' ' -f1
  fi
}

read -r ver url <<<"$(item "$2")"
old=$(sed -nE 's/^  version "(.*)"/\1/p' "$f")
[ "$old" = "$ver" ] && exit 0

if grep -q '^  sha256 arm:' "$f"; then
  arm=$(sed -nE 's/^  arch arm: "([^"]+)".*/\1/p' "$f")
  intel=$(sed -nE 's/^  arch .*intel: "([^"]+)".*/\1/p' "$f")
  read -r intel_ver intel_url <<<"$(item "${2//$arm/$intel}")"
  [ "$intel_ver" = "$ver" ] || { echo "arch feeds disagree: $arm $ver, $intel $intel_ver" >&2; exit 1; }
  arm_sum=$(sum "$url")
  intel_sum=$(sum "$intel_url")
  sed -i.bak -E "s/^  version \".*\"/  version \"$ver\"/; s/^(  sha256 arm: +)\".*\"/\1\"$arm_sum\"/; s/^( +intel: +)\".*\"/\1\"$intel_sum\"/" "$f"
else
  s=$(sum "$url")
  sed -i.bak -E "s/^  version \".*\"/  version \"$ver\"/; s/^  sha256 \".*\"/  sha256 \"$s\"/" "$f"
fi
rm -f "$f.bak"
echo "$ver"
