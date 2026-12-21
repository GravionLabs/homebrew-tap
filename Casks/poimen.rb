cask "poimen" do
  version "0.82.0"
  sha256 "9ea8dabd7681023ca10ddcfad1f01a85438a1a0030bf577a55c9b3f62ef0e629"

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
