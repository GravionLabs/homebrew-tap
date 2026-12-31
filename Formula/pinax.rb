class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.0/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "7651b738a7fcb5ad701f5e5f971c8a8d14c0f599432fc319ffefa6349a5da562"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.0/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "2b8f931dae13c9176f55f98b115f8c3318b79c9a605a9c7153c5f0a613dd77b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.0/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "606057f097158d380dd3ad97740f9f53b3c75a801f6936cc0656bcdbb24989f6"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.0/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7918297845f961cf3a2bab113e30074c4f96ca60ac7300b4bde9dadaaceb715b"
    end
  end

  def install
    bin.install "pinax"
    # For bash, zsh and fish, the default shells.
    generate_completions_from_executable(bin/"pinax", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinax --version")
  end
end
