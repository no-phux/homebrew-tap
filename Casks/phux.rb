# Generated from tools/phux-app.json. Do not edit by hand.
cask "phux" do
  version "2.2.2"
  sha256 "b0e532bceec36ae0629e02bb6ecaf4f9a93bf44ac536b96adab775e856cbdfd1"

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
