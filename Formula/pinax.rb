class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.22.0/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "b910b6a7adc7806fea15dd6743c7daf1f58989bdabf87f587c09bc4b1c5f78a1"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.22.0/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "be381aba69da59ebbadbd6cbdeef4311a0217d2fb99df59db6d86a2358e2144c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.22.0/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba783c5653d33b13411a5aba881c6125eeb6d4f6b011288713a15131786aa4bb"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.22.0/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e793963d3231a2fcb7e92ff78c3bc9d55af26b8e6635460d673429a945a05605"
    end
  end

  def install
    bin.install "pinax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
