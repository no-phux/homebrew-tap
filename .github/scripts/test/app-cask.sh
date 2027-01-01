#!/usr/bin/env bash
# Offline renderer, platform floor and security contracts of the desktop app.
set -euo pipefail
root="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$root"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export TAG=v1.2.3 VERSION=1.2.3
export MAC_SHA256=0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef
bash .github/scripts/render/phux-app.sh "$work/cask.rb"
ruby -c "$work/cask.rb" >/dev/null
for expected in \
  'cask "phux" do' \
  'version "1.2.3"' \
  "sha256 \"$MAC_SHA256\"" \
  'url "https://github.com/no-phux/phux/releases/download/v#{version}/phux-desktop-v#{version}-aarch64-apple-darwin.tar.gz"' \
  'depends_on arch: :arm64' \
  'depends_on formula: "no-phux/tap/phux"' \
  'depends_on macos: :sonoma' \
  'target: "Phux.app"'; do
  grep -Fq "$expected" "$work/cask.rb" || { echo "FAIL app cask lacks: $expected" >&2; exit 1; }
done
if grep -Eq 'quarantine|xattr|postflight' "$work/cask.rb"; then
  echo "FAIL app cask bypasses security" >&2; exit 1
fi
if grep -q 'auto_updates' "$work/cask.rb"; then
  echo "FAIL brew upgrade would leave the app behind its phux" >&2; exit 1
fi
if TAG=rune-v1.2.3 bash .github/scripts/render/phux-app.sh "$work/wrong.rb" 2>/dev/null; then
  echo "FAIL renderer accepted a Rune tag" >&2; exit 1
fi
if MAC_SHA256=invalid bash .github/scripts/render/phux-app.sh "$work/wrong.rb" 2>/dev/null; then
  echo "FAIL renderer accepted an invalid checksum" >&2; exit 1
fi
# Whoever has an older desktop app gets this one.
for retired in phux-blood phux-rune phux-cockpit phux-desktop; do
  jq -e --arg old "$retired" '.[$old] == "phux"' cask_renames.json >/dev/null
  [[ ! -e "tools/$retired.json" && ! -e "Casks/$retired.rb" ]]
done
echo "ok   app cask, platform floor, security and older names"
