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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.5.0/quartermaster-0.5.0-macos-arm64.tar.gz"
      sha256 "399bfa2559ed2ba3d37003abd7bc4f125de607677cef5b09d1fea3d1e1ecec86"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.5.0/quartermaster-0.5.0-macos-x86_64.tar.gz"
      sha256 "c3556d5001239e13d8e3c7944eb4825262422ef75030fc21a8a44aadc98cd0db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.5.0/quartermaster-0.5.0-linux-arm64.tar.gz"
      sha256 "e670c2d5dbf74bcd778ce9022ab98dc754c9bf897e89717ecaed066293b27c5b"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.5.0/quartermaster-0.5.0-linux-x86_64.tar.gz"
      sha256 "b7fe34623feed247185348503b50e0588d8331ce3e4fcab0876f61ae2cc23f99"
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
