cask "poimen" do
  version "0.61.0"
  sha256 "fdf77367f5c1f487ce91dd9e7ced3e1b667e70c189f2b4f660044987fd8a82a6"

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
