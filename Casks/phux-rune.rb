# Generated from tools/phux-rune.json. Do not edit by hand.
cask "phux-rune" do
  version "0.1.104"
  sha256 "2c0b29af4e2fa1c2ef7cc334e60b92b3f3d115ac7c69dad2a1d4588cdc5c9221"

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
