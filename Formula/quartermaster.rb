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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.2/quartermaster-0.6.2-macos-arm64.tar.gz"
      sha256 "ab76c451e6861abace68368161ddcd2e4dc6d4ca19746620046ebbe7e0d153b3"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.2/quartermaster-0.6.2-macos-x86_64.tar.gz"
      sha256 "02a8f7fb1b817ec67b314b96412b59fcdd118945befb0c3a223abbd4a22554f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.2/quartermaster-0.6.2-linux-arm64.tar.gz"
      sha256 "c95f1135f005701d9a5fd082efddf4cc7c1f9a8c695464d185663cc74560a746"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.2/quartermaster-0.6.2-linux-x86_64.tar.gz"
      sha256 "7c207bf2a5deb63d1bf3ec845ae909197c7de6de6e12b73128f751d65de398a5"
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
