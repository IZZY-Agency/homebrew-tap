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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.3/quartermaster-0.7.3-macos-arm64.tar.gz"
      sha256 "4cba739a007206dd1866032fa71055ca53f497a6d195c40e1612d615f847e8c5"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.3/quartermaster-0.7.3-macos-x86_64.tar.gz"
      sha256 "4cc27f96301d23871c999c46458e75cc21339122112df30eb5b3b89a8030e8b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.3/quartermaster-0.7.3-linux-arm64.tar.gz"
      sha256 "5bfa306dfa13356f9a70b8ec50f15b96a539ca71c35ed43d00c67c6f6b40a74c"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.3/quartermaster-0.7.3-linux-x86_64.tar.gz"
      sha256 "16b0b9ab58006e9466efea280dcb1015d26e08769d412dac9278def894f093ea"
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
