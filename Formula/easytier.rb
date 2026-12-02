class Easytier < Formula
  desc "Simple, decentralized mesh VPN with WireGuard support (CLI: core + cli)"
  homepage "https://github.com/EasyTier/EasyTier"
  version "2.6.4"
  license "LGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/EasyTier/EasyTier/releases/download/v#{version}/easytier-macos-aarch64-v#{version}.zip"
      sha256 "4be1882d1aa36d31c1d6ba0596f2cf8a097e371f8da124212324b2e0f8df7e4b"
    end
    on_intel do
      url "https://github.com/EasyTier/EasyTier/releases/download/v#{version}/easytier-macos-x86_64-v#{version}.zip"
      sha256 "89fc28a6e6995259d76ce3f11775220e8a21c760e94df91a6a9db30a69b6982e"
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
