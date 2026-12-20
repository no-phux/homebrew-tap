# Generated from tools/phux-rune.json. Do not edit by hand.
cask "phux-rune" do
  version "0.1.99"
  sha256 "2359964400bee2c0a5a8b508fdc162a4d7b8131a9551f1794fcd720f534362ec"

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
