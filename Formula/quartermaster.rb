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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.0/quartermaster-0.6.0-macos-arm64.tar.gz"
      sha256 "0de0387890686f3db64e378a55b4ffc09400b786b841f2a8eae644cce8bb3456"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.0/quartermaster-0.6.0-macos-x86_64.tar.gz"
      sha256 "f5c4046170daa90b8e1480c6ba3e126fd5e0b4af042158cf4d4d80e15afff635"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.0/quartermaster-0.6.0-linux-arm64.tar.gz"
      sha256 "80ee2ebbab4d5f43e4bf148c40a21e882f8554573155955c8e31b9fe5f794a2d"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.0/quartermaster-0.6.0-linux-x86_64.tar.gz"
      sha256 "868f3664eec8a9f5ff257731084956a2489f4a50a4b5a57e49e75c12c959d36d"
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
