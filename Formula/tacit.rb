class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.1.0/tacit-2.1.0-osx-arm64.tar.gz"
      sha256 "b0b42f88d57b0d98ba1bf3c2a20957ad2ee4a720e22e69022e2ef8178b49653e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.1.0/tacit-2.1.0-linux-x64.tar.gz"
      sha256 "5217fadc27d79620452cc5a503a275b00127d55a2f2ba7312aea8ae00f9d8bd3"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.1.0/tacit-2.1.0-linux-arm64.tar.gz"
      sha256 "7d7fddf05a302f4ed1c09f91c16880585b9a1ed9b1439e01f6dc8986a41bf073"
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
