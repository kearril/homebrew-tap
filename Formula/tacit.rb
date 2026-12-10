class Tacit < Formula
  desc "Local-first, plain-Markdown personal memory shared by AI agents across clients and machines"
  homepage "https://github.com/kearril/tacit-memory"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kearril/tacit-memory/releases/download/v2.0.0/tacit-2.0.0-osx-arm64.tar.gz"
      sha256 "88d95c55bb0f25c842ec20b42522b810641a4b01f236a3bb43c4f7df94c4f8b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kearril/tacit-memory/releases/download/v2.0.0/tacit-2.0.0-linux-x64.tar.gz"
      sha256 "eea4645ceb9145ed45a80076f95fe5a258be6d78b8793c82e34cacca66c9aa99"
    end
    on_arm do
      url "https://github.com/kearril/tacit-memory/releases/download/v2.0.0/tacit-2.0.0-linux-arm64.tar.gz"
      sha256 "b6b8b5289369fbaef869c917b685ab4ba773638cf5391af845c69d335263d753"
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
