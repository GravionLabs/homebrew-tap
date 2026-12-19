cask "poimen" do
  version "0.76.2"
  sha256 "2d98cc6e900f56587a468d1a3b33b8a55bb252e41c4531ecc31cdeb85a57e3d9"

  url "https://github.com/GravionLabs/poimen/releases/download/v#{version}/poimen_#{version}_aarch64.dmg"
  name "poimen"
  desc "Coordinates AI coding agent sessions in terminals"
  homepage "https://gravionlabs.github.io/poimen/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "poimen.app"
  binary "#{appdir}/poimen.app/Contents/MacOS/poimen"

  zap trash: [
    "~/.config/poimen",
    "~/.local/state/poimen",
    "~/Library/Application Support/dev.gravionlabs.poimen",
    "~/Library/Caches/dev.gravionlabs.poimen",
    "~/Library/Saved Application State/dev.gravionlabs.poimen.savedState",
    "~/Library/WebKit/dev.gravionlabs.poimen",
  ]
end
