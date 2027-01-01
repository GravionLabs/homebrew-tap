class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.2/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "ce9105a71215ee9335452e65d06dae2588040ff3ad322becb15c347f6e844d12"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.2/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "835404c770751d439911e33afff36a2134f4ef6920d7a292718c1a1212b7bf96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.2/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f03f496230f2b5ec1962310c3f7ff825eda4937402a6e040fd22f040c947f1f2"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.27.2/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6f7bae5ac2bb89c9f4a4f697eb477683af8fa404a2fe3d9619044e22d1402fb"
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
