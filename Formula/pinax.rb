class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.0/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "122daaa6728148abd2a0c348acef0784f5f54669aadca3922bd53093a4b94d64"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.0/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "8e728970b231a0b2be3b293218d1d6e1cf25292990c65684b8b86c0bcf22748b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.0/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0726ce220596a4032b44b7c78a1d679192706ffecba37b0ecc2952021e2f0028"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.21.0/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d23742617a1d6851fd937632bbe6b3b10724211fe95528c726d0874644da60d1"
    end
  end

  def install
    bin.install "pinax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
