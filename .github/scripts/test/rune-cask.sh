#!/usr/bin/env bash
# Offline renderer, platform floor, security and rename contracts.
set -euo pipefail
root="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$root"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export TAG=rune-v1.2.3 VERSION=1.2.3
export DMG_SHA256=0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef
bash .github/scripts/render/phux-rune.sh "$work/cask.rb"
ruby -c "$work/cask.rb" >/dev/null
for expected in \
  'cask "phux-rune" do' \
  'version "1.2.3"' \
  "sha256 \"$DMG_SHA256\"" \
  'url "https://github.com/no-phux/phux/releases/download/rune-v#{version}/phux-rune-#{version}-macos-arm64.dmg"' \
  'regex(/^rune-v(\d+(?:\.\d+)+)$/i)' \
  'strategy :github_releases' \
  'auto_updates true' \
  'depends_on arch: :arm64' \
  'depends_on macos: ">= :sonoma"' \
  'app "Phux Rune.app"'; do
  grep -Fq "$expected" "$work/cask.rb"
done
if grep -Eq 'quarantine|xattr|postflight|depends_on formula' "$work/cask.rb"; then
  echo "FAIL Rune cask bypasses security or requires a separate CLI" >&2
  exit 1
fi
if TAG=v1.2.3 bash .github/scripts/render/phux-rune.sh "$work/wrong.rb" 2>/dev/null; then
  echo "FAIL renderer accepted a CLI tag" >&2; exit 1
fi
if TAG=desktop-v1.2.3 bash .github/scripts/render/phux-rune.sh "$work/wrong.rb" 2>/dev/null; then
  echo "FAIL renderer accepted a retired desktop tag" >&2; exit 1
fi
if DMG_SHA256=invalid bash .github/scripts/render/phux-rune.sh "$work/wrong.rb" 2>/dev/null; then
  echo "FAIL renderer accepted an invalid checksum" >&2; exit 1
fi
# Cockpit and the retired GPUI desktop both migrate straight to Rune.
jq -e '."phux-cockpit" == "phux-rune" and ."phux-desktop" == "phux-rune"' cask_renames.json >/dev/null
for retired in phux-cockpit phux-desktop; do
  [[ ! -e "tools/$retired.json" && ! -e "Casks/$retired.rb" ]]
done
echo "ok   Rune cask, platform floor, security and Cockpit/Desktop migration"
