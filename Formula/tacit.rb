class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.0/tacit-2.5.0-osx-arm64.tar.gz"
      sha256 "019f7b39b0762fcbcb636b6364321e051cf8c528496cbc72c98dc2e82f2551e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.0/tacit-2.5.0-linux-x64.tar.gz"
      sha256 "773a8135204f9c30804117e8e7c1abaf39ebca98caf21f99ee8d737cc2f6e994"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.5.0/tacit-2.5.0-linux-arm64.tar.gz"
      sha256 "f3893f80bbc9585b430e287babf81a65aa709594efe104d6f72e2fec1c0438b3"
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
