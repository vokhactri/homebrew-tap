class Netbird < Formula
  desc "Connect devices into a WireGuard-based overlay network"
  homepage "https://netbird.io/"
  license "BSD-3-Clause"

  if Hardware::CPU.arm?
    url "https://github.com/netbirdio/netbird/releases/download/v0.85.1/netbird_0.85.1_darwin_arm64.tar.gz"
    sha256 "d2d40c6d3a1fa70ad53ac03f5a6bd5f1a248d3971d465131bacf9931205c24c0"
  else
    url "https://github.com/netbirdio/netbird/releases/download/v0.85.1/netbird_0.85.1_darwin_amd64.tar.gz"
    sha256 "13033de24645de7b7e9446fd8d0aca30eb41a7df02c23026909ef0a63f0a9a2d"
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
