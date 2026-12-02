class Easytier < Formula
  desc "Simple, decentralized mesh VPN with WireGuard support (CLI: core + cli)"
  homepage "https://github.com/EasyTier/EasyTier"
  license "LGPL-3.0-only"

  # Follows the newest vX.Y.Z release tag, prereleases included.
  livecheck do
    url "https://github.com/EasyTier/EasyTier.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  on_macos do
    on_arm do
      url "https://github.com/EasyTier/EasyTier/releases/download/v2.7.1/easytier-macos-aarch64-v2.7.1.zip"
      sha256 "3a1f660237de475cba4a9644b95e04469c4f78c617c9a68e9cd7f41d9706f94d"
    end
    on_intel do
      url "https://github.com/EasyTier/EasyTier/releases/download/v2.7.1/easytier-macos-x86_64-v2.7.1.zip"
      sha256 "26693f4aa684b4420c04dccfe282120df670dcb1100ead4ad82fe09c1a93ce15"
    end
  end

  def install
    bin.install "easytier-core", "easytier-cli"
  end

  post_install_steps do
    mkdir_p "easytier", base: :etc
    mkdir_p "log/easytier", base: :var
  end

  def caveats
    <<~EOS
      Put the node config at:
        #{etc}/easytier/config.toml
      The service needs root to create the TUN device:
        sudo brew services start easytier
      Inspect with `easytier-cli peer` (RPC 127.0.0.1:15888).
    EOS
  end

  service do
    run [opt_bin/"easytier-core", "-c", etc/"easytier/config.toml",
         "--console-log-level", "off",
         "--file-log-level", "warn", "--file-log-dir", var/"log/easytier",
         "--file-log-size", "10", "--file-log-count", "3"]
    require_root true
    keep_alive true
    error_log_path var/"log/easytier/stderr.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/easytier-core --version")
  end
end
