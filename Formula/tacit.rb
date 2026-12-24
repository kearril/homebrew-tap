class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.4.0/tacit-2.4.0-osx-arm64.tar.gz"
      sha256 "d9b6fd257393fc91c35aaec7f2cb4d2b2c9a9ec4d6a141d17e4411f1d0ebb2e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.4.0/tacit-2.4.0-linux-x64.tar.gz"
      sha256 "93f1b936bd8acbc5cad03c92e924a0f71f55c5b3adb63874a6b60bfb0650589f"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.4.0/tacit-2.4.0-linux-arm64.tar.gz"
      sha256 "c2e5e58105550cc3849b20e1540566e46afb84087dfe3798d07dbb866560c3ab"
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
