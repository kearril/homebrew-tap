class Tacit < Formula
  desc "Local-first, plain-Markdown personal memory shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-memory"
  version "2.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-memory/releases/download/v2.0.1/tacit-2.0.1-osx-arm64.tar.gz"
      sha256 "2790fa34df6b9a112bba5007554e65fc817352895d5d6550cd9874e382420770"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-memory/releases/download/v2.0.1/tacit-2.0.1-linux-x64.tar.gz"
      sha256 "bbd1a1cadfedf187998c0cec43d2a27111dfa288a328e43d1d949073971ece7a"
    end
    on_arm do
      url "https://github.com/kearril/tacit-memory/releases/download/v2.0.1/tacit-2.0.1-linux-arm64.tar.gz"
      sha256 "e90415adef5aa9123d336e461a8c0cea00351a3c7fe57de9aca83d11a7e14add"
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
