class Tacit < Formula
  desc "Local-first, plain-Markdown personal context layer shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-context"
  version "2.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.0/tacit-2.3.0-osx-arm64.tar.gz"
      sha256 "6221d5a4a7be1a4c81015de9fa7f9b077c11205979c50fef657dd8bc53dad79f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.0/tacit-2.3.0-linux-x64.tar.gz"
      sha256 "c96247bac423896b381918a7063c70fc05575aaf957789cda64be4b481e0fb94"
    end
    on_arm do
      url "https://github.com/kearril/tacit-context/releases/download/v2.3.0/tacit-2.3.0-linux-arm64.tar.gz"
      sha256 "8c7ce4fac5fbc42da06d036657523519412d29b1bbd2b0dbcb7296bac260b9f3"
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
