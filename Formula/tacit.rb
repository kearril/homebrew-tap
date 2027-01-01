class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.6.1/tacit-2.6.1-osx-arm64.tar.gz"
      sha256 "2a43a945d68d1aff7896c45386d3b7b20e0ecac7dcd1e5163257ef2a56fa0c29"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.6.1/tacit-2.6.1-linux-x64.tar.gz"
      sha256 "095fa447a85174598596e6669eb449c8d771c059a701ff624fe496b538e305e5"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.6.1/tacit-2.6.1-linux-arm64.tar.gz"
      sha256 "d77207d82297c850c18a88506c6f1d08822d6b7dedbba9ca6617d3b7a0ad2731"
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
