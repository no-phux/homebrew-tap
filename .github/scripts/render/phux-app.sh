#!/usr/bin/env bash
# Renders the signed, notarized desktop app. Never clear quarantine.
#
# It comes from the archive that `phux update` takes too. In there the app keeps
# its former name, whatever the disk image calls it; it is installed as Phux.
#
# The app runs the `phux` command, so the cask brings the formula. It declares
# no `auto_updates`: with a phux that Homebrew installed, the app and
# `phux update` leave updating to Homebrew, so `brew upgrade` has to bring both.
set -euo pipefail

out="${1:?usage: phux-app.sh <out-file>}"
: "${TAG:?}" "${VERSION:?}" "${MAC_SHA256:?}"
[[ "$TAG" == "v$VERSION" && "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
[[ "$MAC_SHA256" =~ ^[0-9a-f]{64}$ ]]

cat > "$out" <<EOF
# Generated from tools/phux-app.json. Do not edit by hand.
cask "phux" do
  version "$VERSION"
  sha256 "$MAC_SHA256"

  url "https://github.com/no-phux/phux/releases/download/v#{version}/phux-desktop-v#{version}-aarch64-apple-darwin.tar.gz"
  name "Phux"
  desc "Desktop app for phux terminal sessions and coding agents"
  homepage "https://phux.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "no-phux/tap/phux"
  depends_on macos: :sonoma

  app "phux-desktop-v#{version}-aarch64-apple-darwin/Phux Blood.app", target: "Phux.app"

  caveats do
    "The app needs macOS 14.4 or newer."
  end
end
EOF
