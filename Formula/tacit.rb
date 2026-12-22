class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.1/tacit-2.3.1-osx-arm64.tar.gz"
      sha256 "043dd6388e286b0113d196c39a213d7033f68a1992c1e40947d29ee1eb34afe7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.1/tacit-2.3.1-linux-x64.tar.gz"
      sha256 "d7eeed04542a266f2b423a126e7f73c8cc94c58598e70e69169677bc19d37b52"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.1/tacit-2.3.1-linux-arm64.tar.gz"
      sha256 "ae80b9c45694ac89c69c2a68905403bb6a5e196731e258256f69e0386395f919"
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
