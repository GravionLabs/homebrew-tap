class Pinax < Formula
  desc "Local read mirror of GitHub issues for coding agents"
  homepage "https://gravionlabs.github.io/pinax/"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.26.0/pinax-aarch64-apple-darwin.tar.gz"
      sha256 "56211ddb8f7dcc07b304b29ffbb67737dee89b218ef934828daa4e99d94043a5"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.26.0/pinax-x86_64-apple-darwin.tar.gz"
      sha256 "59971f2a11954eaf3aafc8b3d21e9eeed514f84812204ae76a0ad49cdb0e2726"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.26.0/pinax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec2d519a522a39ee0b1dc72174a137423f1a7fabf0d3678191e75c7f41eb0fc3"
    end
    on_intel do
      url "https://github.com/GravionLabs/pinax/releases/download/v0.26.0/pinax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "275d41b001df32cbd9882037d54013dea1e853740c2471b7d444f297fd3c67ca"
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
