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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.1/quartermaster-0.6.1-macos-arm64.tar.gz"
      sha256 "ed66f3a94c69ece8006f917f9bea94d78864c0ed6f4abe94339b98a728593b79"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.1/quartermaster-0.6.1-macos-x86_64.tar.gz"
      sha256 "9fb94c5ec27b8d1322f4190a81e6ecb4a4cc44be00cad836b599a5ef0e1eeacf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.1/quartermaster-0.6.1-linux-arm64.tar.gz"
      sha256 "85934fc15113b3d85429aeda0d7ad3377862cc6e88db3b24d32df8fa02ea740c"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.1/quartermaster-0.6.1-linux-x86_64.tar.gz"
      sha256 "1c280d2d5a84491091c68e4931812183ced2ea590384c9eb9db3bb6f4c525bd7"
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
