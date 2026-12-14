class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.1.1/tacit-2.1.1-osx-arm64.tar.gz"
      sha256 "277c107e27e6dcff6bad37fab3536fc8f45801059e08bfed8aa4832e0cf2904e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.1.1/tacit-2.1.1-linux-x64.tar.gz"
      sha256 "927ecf45777f38ea468cf6ce034b92e437219c3329b5d6f8dc3a0e63a53865c5"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.1.1/tacit-2.1.1-linux-arm64.tar.gz"
      sha256 "293ae65c7e3f7f28e5f961cc449ae3f70e657e4238f032d912cad8d4a48a4661"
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
