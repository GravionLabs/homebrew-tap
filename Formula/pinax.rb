class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.1/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "241329f311e72561da10293ff87a1279257a5b2a60f3c28f73007fc71012eaef"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.1/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "87e72683cc8ddf3d7eaee0472a51e941ca81726fae2872608813adbcca3d77ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.1/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b17d1a5a69a7427eeed435c2f0d1ecbc9defab36e69dcfd4200b431f008533f"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.1/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "636565484f1c321f0262a99a9bc8b5e3c2ca7259cadc05983b8bb008701c306c"
    end
  end

  def install
    bin.install "pinax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
