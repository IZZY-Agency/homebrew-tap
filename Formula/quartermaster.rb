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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.2/quartermaster-0.8.2-macos-arm64.tar.gz"
      sha256 "6b45c421b0502015d62b01960cc48b8e24ff8ba452316031957a350cb33fbfe5"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.2/quartermaster-0.8.2-macos-x86_64.tar.gz"
      sha256 "7d097e82a245a44848de231a32ed57db0e8b051c7918f7fe0e074e3077efdce4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.2/quartermaster-0.8.2-linux-arm64.tar.gz"
      sha256 "080f793e5a2f312d0c63a2d047f90c6703508a2b98ecda6274b08891d8062aaf"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.2/quartermaster-0.8.2-linux-x86_64.tar.gz"
      sha256 "3aa07870d791f9817a76786b9ecb0b8d13304cbff19bd1b9a9fbcdbf04346d0c"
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
