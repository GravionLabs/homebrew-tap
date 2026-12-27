class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.25.0/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "def25e2956bff9be24332e938dd0697e51864a813f2ba4f1d7496422ee764826"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.25.0/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "40751554e5877808ff2ece886597949ba77ac9f15acf35e528787975a20f440d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.25.0/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f177dc3a87af6835d83723d07b7fadaf9a84a65d8a2023cba1cc1ee0dba37e0"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.25.0/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6cf355a51d3eb48f1264a9a4680dca69e6b0cd2d1ebb7f3661619fb0347a721"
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
