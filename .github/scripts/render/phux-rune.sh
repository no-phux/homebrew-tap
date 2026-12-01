#!/usr/bin/env bash
# Renders the signed, notarized Phux Rune DMG. Never clear quarantine.
set -euo pipefail

out="${1:?usage: phux-rune.sh <out-file>}"
: "${TAG:?}" "${VERSION:?}" "${DMG_SHA256:?}"
[[ "$TAG" == "rune-v$VERSION" && "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
[[ "$DMG_SHA256" =~ ^[0-9a-f]{64}$ ]]

cat > "$out" <<EOF
# Generated from tools/phux-rune.json. Do not edit by hand.
cask "phux-rune" do
  version "$VERSION"
  sha256 "$DMG_SHA256"

  url "https://github.com/no-phux/phux/releases/download/rune-v#{version}/phux-rune-#{version}-macos-arm64.dmg"
  name "Phux Rune"
  desc "Desktop app for phux terminal sessions and coding agents"
  homepage "https://phux.sh/"

  livecheck do
    url :url
    regex(/^rune-v(\\d+(?:\\.\\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Phux Rune.app"

  zap trash: "~/Library/Application Support/sh.phux.rune"
end
EOF
