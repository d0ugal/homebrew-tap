class Graith < Formula
  desc "Terminal session manager for AI coding agents"
  homepage "https://github.com/d0ugal/graith"
  version "0.73.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d0ugal/graith/releases/download/v0.73.35/graith_0.73.35_darwin_arm64.tar.gz"
      sha256 "1f893adfbccfc3f1ba948d45a603a7e21b731e9926cea210122babb29453e12c"
    else
      odie "graith supports only Apple Silicon on macOS"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/d0ugal/graith/releases/download/v0.73.35/graith_0.73.35_linux_amd64.tar.gz"
      sha256 "bc8070946d2e7eecf78fd17e54232357c871c59ffa6734b9e8058b317a496170"
    elsif Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/d0ugal/graith/releases/download/v0.73.35/graith_0.73.35_linux_arm64.tar.gz"
      sha256 "4ddf54b762248cc8ffd884006db0cd29e03f9800f0305aeae86bb0dc33e85830"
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
