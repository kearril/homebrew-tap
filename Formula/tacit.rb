class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.2.0/tacit-2.2.0-osx-arm64.tar.gz"
      sha256 "58834a502bc06130bc5af845be409e71990281c843ebf96a9011546e9e4cdd3f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.2.0/tacit-2.2.0-linux-x64.tar.gz"
      sha256 "895008e4af659b98be9209e9a10841ccfceac1dc5e29910f7c0d9f189c35fdc9"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.2.0/tacit-2.2.0-linux-arm64.tar.gz"
      sha256 "7d685e67170f32c144877dfddb2b1520b66e65448eaf14ce81a1a057955b3689"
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
