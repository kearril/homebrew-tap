class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.6.0/tacit-2.6.0-osx-arm64.tar.gz"
      sha256 "9695c484c1e6ffcc6d21e7abf68ad61cfb558614dd0164ff6672b5b74dba15f5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.6.0/tacit-2.6.0-linux-x64.tar.gz"
      sha256 "253c9886f2b2e0e9d439e0257edd7636988f3e6cbe8a4dbb7c666fb8b6e43579"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.6.0/tacit-2.6.0-linux-arm64.tar.gz"
      sha256 "13b24002837c63c053302147164ba32ea21d04d7454eccf6f6bede3a61ac7aaa"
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
