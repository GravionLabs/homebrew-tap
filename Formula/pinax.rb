class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.20.1/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "bd5d431b4ccea4c589dcef0035fcc1f6a1c6a0c280807052e5486bd6f2fc9351"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.20.1/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "1e51705a0c6c6cfaec47a74ee4fa12c1c954b6c0e6ac6519d5924ca416524257"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.20.1/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71420f35e7894a2f2009096e2eddd565b406854f5e6e8ae056c7eb4b71097ec4"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.20.1/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5a8d3bece64cd5bf0092669c98d1c65d6f50e86f6da8ca7305ccde4826508ee"
    end
  end

  def install
    bin.install "pinax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
