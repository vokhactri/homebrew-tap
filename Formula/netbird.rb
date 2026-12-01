class Netbird < Formula
  desc "Connect devices into a WireGuard-based overlay network"
  homepage "https://netbird.io/"
  license "BSD-3-Clause"

  if Hardware::CPU.arm?
    url "https://github.com/netbirdio/netbird/releases/download/v0.84.1/netbird_0.84.1_darwin_arm64.tar.gz"
    sha256 "562fd181103e9d62340a7bb1b5cebde57d8823beb310a0b92205d4f2d2f83145"
  else
    url "https://github.com/netbirdio/netbird/releases/download/v0.84.1/netbird_0.84.1_darwin_amd64.tar.gz"
    sha256 "3f1bfd277ada033f5597d7e21e4f07775310846921f487a101a584d71f1fa373"
  end

  livecheck do
    url "https://github.com/netbirdio/netbird"
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "netbird"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/netbird version")
  end
end
