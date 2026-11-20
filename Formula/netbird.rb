class Netbird < Formula
  desc "Connect devices into a WireGuard-based overlay network"
  homepage "https://netbird.io/"
  license "BSD-3-Clause"

  if Hardware::CPU.arm?
    url "https://github.com/netbirdio/netbird/releases/download/v0.83.2/netbird_0.83.2_darwin_arm64.tar.gz"
    sha256 "0f927b6d75f5b7fc9fbae7450bc033810cee50f8cb0f243956e489514cbe4437"
  else
    url "https://github.com/netbirdio/netbird/releases/download/v0.83.2/netbird_0.83.2_darwin_amd64.tar.gz"
    sha256 "f1aff3e3456a9bda166734417b214dae6531d1120b391f10eb1db27042a1ba19"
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
