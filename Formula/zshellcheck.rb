class Zshellcheck < Formula
  desc "Static analysis and auto-fix for Zsh scripts"
  homepage "https://github.com/afadesigns/zshellcheck"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/afadesigns/zshellcheck/releases/download/v1.8.1/zshellcheck_Darwin_arm64.tar.gz"
    sha256 "7a447618f30a86648c48a0ce36311bf4cfa691029ec7762c88eb01e3840cf692"
  else
    url "https://github.com/afadesigns/zshellcheck/releases/download/v1.8.1/zshellcheck_Darwin_x86_64.tar.gz"
    sha256 "08e55a1f59926c21af99942104073b54a5950d42fe2bc6b0884fa0d3b61648e9"
  end

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "zshellcheck"
    man1.install "man/man1/zshellcheck.1"
    bash_completion.install "completions/bash/zshellcheck-completion.bash" => "zshellcheck"
    zsh_completion.install "completions/zsh/_zshellcheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zshellcheck --version")
    (testpath/"t.zsh").write "echo $x\n"
    assert_match "ZC1075", shell_output("#{bin}/zshellcheck t.zsh", 1)
  end
end
