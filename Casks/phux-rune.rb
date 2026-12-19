# Generated from tools/phux-rune.json. Do not edit by hand.
cask "phux-rune" do
  version "0.1.97"
  sha256 "a80e6966aedad776ea8f7e08d8b0e2af50d05b38ee58ca7e1403ea20d9666509"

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
