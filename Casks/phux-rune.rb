# Generated from tools/phux-rune.json. Do not edit by hand.
cask "phux-rune" do
  version "0.1.110"
  sha256 "01a6d860ba3353c9a1cc9bd6f9b4855cbc709717b58453f8bb65b5e5c36c57d3"

  url "https://github.com/no-phux/phux/releases/download/rune-v#{version}/phux-rune-#{version}-macos-arm64.dmg"
  name "Phux Rune"
  desc "Desktop app for phux terminal sessions and coding agents"
  homepage "https://phux.sh/"

  livecheck do
    url :url
    regex(/^rune-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Phux Rune.app"

  zap trash: "~/Library/Application Support/sh.phux.rune"
end
