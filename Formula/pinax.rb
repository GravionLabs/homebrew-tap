class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.1/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "b8f949f962daac812158b3701e05bcc62dbef4b1ea4b87a148c7e22a464394ac"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.1/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "dbc28a255bcb361a9197a59056ef55965be102fcf2ed2d752bffb8e888c36e6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.1/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b3763f63d738b8b93ed636b8a93d89e76bf9e9a041a3e1a2ffba76db74b0c5c"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.1/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba29088c1ca44fad22b6399f75a05fcb981f884989390f32a60146e8bf98e4d9"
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
