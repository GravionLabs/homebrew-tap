class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.23.0/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "d4068732df16c0287898113b77e877113cdcbf16400df639b669520dd028703c"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.23.0/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "55fa8bd6fec08a1a02f8e6215beea1e99ae94377ed6fbbae4b0ba41b6b926545"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.23.0/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b57c82065ac2f8fe02e222f1177f47631eef467e5b4ba59ef96f864fa34b599c"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.23.0/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "815db6a577aae778a63a49edeaabe20831ef9141dfd9da5dca0e2a63d7d9022d"
    end
  end

  def install
    bin.install "pinax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
