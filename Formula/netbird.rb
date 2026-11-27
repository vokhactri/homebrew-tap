class Netbird < Formula
  desc "Connect devices into a WireGuard-based overlay network"
  homepage "https://netbird.io/"
  license "BSD-3-Clause"

  if Hardware::CPU.arm?
    url "https://github.com/netbirdio/netbird/releases/download/v0.84.0/netbird_0.84.0_darwin_arm64.tar.gz"
    sha256 "35474a4cb7ff2295c6f6eee3494747c017f61f711b9db2c5c5d45fc649d63a05"
  else
    url "https://github.com/netbirdio/netbird/releases/download/v0.84.0/netbird_0.84.0_darwin_amd64.tar.gz"
    sha256 "514e0b6f02c0d618ac73a87545a476d0436acf1ec3f426a42875124e6ff92064"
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
