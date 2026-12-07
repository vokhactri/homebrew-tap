class Netbird < Formula
  desc "Connect devices into a WireGuard-based overlay network"
  homepage "https://netbird.io/"
  license "BSD-3-Clause"

  if Hardware::CPU.arm?
    url "https://github.com/netbirdio/netbird/releases/download/v0.85.0/netbird_0.85.0_darwin_arm64.tar.gz"
    sha256 "75bec90d15df03158e221d61ee5948f46d0f3967cfef79534a6d597105fde93d"
  else
    url "https://github.com/netbirdio/netbird/releases/download/v0.85.0/netbird_0.85.0_darwin_amd64.tar.gz"
    sha256 "1493d808b746f3bc53f9ffb5b1763f2928c65b6bbc3f529cef197a090857ab00"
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
