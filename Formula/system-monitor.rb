class SystemMonitor < Formula
  desc "Lightweight cross-platform system monitoring tool with desktop notifications"
  homepage "https://github.com/miky-rola/system-monitor"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/miky-rola/system-monitor/releases/download/v0.5.0/system-monitor-macos-aarch64.tar.gz"
      sha256 "e252d0d3bb633cd64485bb4eff7972fac3069d036129bc5b93874cdf28640b23"
    end

    on_intel do
      url "https://github.com/miky-rola/system-monitor/releases/download/v0.5.0/system-monitor-macos-x86_64.tar.gz"
      sha256 "889c3125a22abda4fe0183a086b4f0af01b4abac38b2f632b89b4afefd0e2d79"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miky-rola/system-monitor/releases/download/v0.5.0/system-monitor-linux-x86_64.tar.gz"
      sha256 "deec83c097bedb76fb5b9fae937d3029c5367343306b233245cb09ad3bb0341b"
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
