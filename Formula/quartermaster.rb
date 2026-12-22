class Quartermaster < Formula
  desc "Picks the model and effort for each Claude Code worker and reviewer"
  homepage "https://github.com/IZZY-Agency/quartermaster"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.1/quartermaster-0.7.1-macos-arm64.tar.gz"
      sha256 "60b05225e59683c1d5da8464f368c3f3bab6c8708de8dfbeb6f057871e6d514a"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.1/quartermaster-0.7.1-macos-x86_64.tar.gz"
      sha256 "a9cd5e3f7435c51a540bb1622af17736e5970e2c2b41782c3c1d6316daf4239b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.1/quartermaster-0.7.1-linux-arm64.tar.gz"
      sha256 "4abf02061bd9e4d197dbd6f1787a4ba22f9d227b05af47846a22e06f1cf51621"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.1/quartermaster-0.7.1-linux-x86_64.tar.gz"
      sha256 "41dcd5b06ab5c01abb8722b37dc6030773363e072c396b25f7a80a1832baaec8"
    end
  end

  def install
    bin.install "qm"
    bin.install "qm-privcheck" if OS.mac?
    pkgshare.install "share/quartermaster/plugins"
  end

  def caveats
    <<~EOS
      Run qm init to set quartermaster up.
    EOS
  end

  test do
    assert_match "qm #{version} (", shell_output("#{bin}/qm --version")
  end
end
