class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.24.0/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "2c3467a75018c6e58c56280b5916ea3bee690f059e269d379e7e74ea82b4045e"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.24.0/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "5cf3b178e8fcddb89864c5c5c5ad609e12055a3303e44db87e434a4a2a7606ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.24.0/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "589e07d948106b6418f1b97e9542b3a08d206448a8bc6792840921018f3d44fb"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.24.0/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b47b7cecea807fa836ee940ef58360e8f5580eab6566433eed4430e9d9ebb30"
    end
  end

  def install
    bin.install "pinax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
