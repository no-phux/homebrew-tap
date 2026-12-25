# Generated from tools/phux-rune.json. Do not edit by hand.
cask "phux-rune" do
  version "0.1.105"
  sha256 "e4101fd81bd6950288fbe923fe24dfb747460aea71f1ca7af29aef4f480d9ea0"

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
