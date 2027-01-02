class Graith < Formula
  desc "Terminal session manager for AI coding agents"
  homepage "https://github.com/d0ugal/graith"
  version "0.73.37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d0ugal/graith/releases/download/v0.73.37/graith_0.73.37_darwin_arm64.tar.gz"
      sha256 "80ac91214b41eae122e305d9304f99be49dbce59366f1119b78bbb6561e99eb8"
    else
      odie "graith supports only Apple Silicon on macOS"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/d0ugal/graith/releases/download/v0.73.37/graith_0.73.37_linux_amd64.tar.gz"
      sha256 "56db7c800d4437461e2f85baa575abd42d0206d84482a767d40400bc7c4caf44"
    elsif Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/d0ugal/graith/releases/download/v0.73.37/graith_0.73.37_linux_arm64.tar.gz"
      sha256 "b36e9a6add3f49adbbbf16525f6b8ece37f19c61ad1fc12c144b84a820055576"
    else
      odie "graith supports only Linux amd64/arm64"
    end
  end

  def install
    bin.install "gr"
    if OS.mac?
      (libexec/"graith").install "GraithNotifier.app"
      (libexec/"graith").install "Graith.app"
    end
  end

  def caveats
    <<~EOS
      To restart the graith daemon after upgrading:
        gr daemon restart

      Before uninstalling on macOS, remove every registered Graith user service:
        gr daemon service remove --all-profiles
    EOS
  end

  test do
    system "#{bin}/gr", "version"
  end
end
