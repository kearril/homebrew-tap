class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.2/tacit-2.3.2-osx-arm64.tar.gz"
      sha256 "42a96b05c07db20f2f1d524e91c6578c8fd29a3a0dcc8b8e11a48bd8d5c6f349"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.2/tacit-2.3.2-linux-x64.tar.gz"
      sha256 "708be744ea04ff2e012c9e3d8139dc67fb25d492169b3b720ad2ad29145d0a95"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.2/tacit-2.3.2-linux-arm64.tar.gz"
      sha256 "5b2374203d8302f10a374b51ff1db20ef7fa5be6eefa802b16bea8e80869e280"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"tacit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tacit --version")
  end
end
