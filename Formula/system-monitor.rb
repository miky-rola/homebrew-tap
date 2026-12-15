class SystemMonitor < Formula
  desc "Lightweight cross-platform system monitoring tool with desktop notifications"
  homepage "https://github.com/miky-rola/system-monitor"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/miky-rola/system-monitor/releases/download/v0.4.3/system-monitor-macos-aarch64.tar.gz"
      sha256 "f59bfd4226f7df9c5d9cd3016bf74f16291ecb42be407b659d7bbd89802e2c74"
    end

    on_intel do
      url "https://github.com/miky-rola/system-monitor/releases/download/v0.4.3/system-monitor-macos-x86_64.tar.gz"
      sha256 "2299829355a97c4df48500f46b7f3d7ae033f6d13fa3da11bd4f13cb230e68b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miky-rola/system-monitor/releases/download/v0.4.3/system-monitor-linux-x86_64.tar.gz"
      sha256 "dda7b1ccb1d91afb57002ee5a3b162f2526bc0d335a597145502ae820590a15a"
    end
  end

  def install
    matched = Dir.glob("system-monitor*").first
    bin.install matched => "system-monitor"
  end

  service do
    run [opt_bin/"system-monitor", "daemon"]
    keep_alive true
    log_path var/"log/system-monitor.log"
    error_log_path var/"log/system-monitor.log"
  end

  test do
    assert_match "system-monitor", shell_output("#{bin}/system-monitor --version")
  end
end
