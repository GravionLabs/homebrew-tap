cask "poimen" do
  version "0.58.2"
  sha256 "f22f45d7f8171093174f039403655f3dfea65f738fcd0a3357cee1233c4471a7"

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
