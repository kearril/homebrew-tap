class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.1/tacit-2.5.1-osx-arm64.tar.gz"
      sha256 "259384942bcb4e27326667bcf119c7e995dc1d3a0df56befb9d8a74f62167c35"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.1/tacit-2.5.1-linux-x64.tar.gz"
      sha256 "74610cc44fab0a57ecb59aa4d85d0a1386bcc5eb38c0d4707a2d6449cca4de1a"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.1/tacit-2.5.1-linux-arm64.tar.gz"
      sha256 "08046c15afca183e9529d09bbd2216caa2073b16ac0288729c015383703774fb"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"tacit"
    bin.install_symlink libexec/"tacit-tray"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tacit --version")
    assert_match version.to_s, shell_output("#{bin}/tacit-tray --version")
  end
end
