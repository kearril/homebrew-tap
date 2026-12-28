class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.5.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.2/tacit-2.5.2-osx-arm64.tar.gz"
      sha256 "58a40fab3c7988490320706e774cfd57d0ea8e0d904ce1eb0338b539415ef58d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.2/tacit-2.5.2-linux-x64.tar.gz"
      sha256 "1769d77fd10353e6197c6bcb0f1f0c7b2b6e5e2c4fa818b1ead7ebb880b4dbcc"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.2/tacit-2.5.2-linux-arm64.tar.gz"
      sha256 "35a4ea9e100c3c2dedb84091e61815c9cb30520cb9db8a75f2c1c575c93e957f"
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
