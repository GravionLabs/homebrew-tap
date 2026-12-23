class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  version "0.20.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v#{version}/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "2f6bf47f3ede7322f9ee9de34fa3bfb12d93ef559e639be0b03b5b0067d4cdf5"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v#{version}/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "7fc4243dbf452dc78886d4460b2425b1326e1b196566a035343c2e13d4e91f1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v#{version}/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5fd5a1763b2f869af4418f4d738fe983ee4f3d1726f709dbabcd43817dd9b54"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v#{version}/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9fd160159d96ae2d5f453440505631f16151bd30ac1e6d82c4186cc997c8f04c"
    end
  end

  def install
    bin.install "pinax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
