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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.1/quartermaster-0.8.1-macos-arm64.tar.gz"
      sha256 "8297f4b6a3550b0d5a94920cdb37def9ceecb753f16978dbea8f9fc578530a4d"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.1/quartermaster-0.8.1-macos-x86_64.tar.gz"
      sha256 "d6544320d9d3a7aa338d0c253db5053bc485c863386dbc8b783f47073ae1d78d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.1/quartermaster-0.8.1-linux-arm64.tar.gz"
      sha256 "770894b159c250f0d3a4f58c535d254ba7a9202c3ed7836bf86d7b11ec3ec8bc"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.1/quartermaster-0.8.1-linux-x86_64.tar.gz"
      sha256 "2e406b0527a55228bd23bc85ca3809eb547e0e10a8295cd9d763c577d799a1a7"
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
