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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.0/quartermaster-0.8.0-macos-arm64.tar.gz"
      sha256 "f759d98c8f0f63804b86fe021bc8a6bcd999526f4b33223ba508a7ab004c5cb5"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.0/quartermaster-0.8.0-macos-x86_64.tar.gz"
      sha256 "08007b11069034c9cd0def54c78eab8ecdad7b53799d746a29cd5bda75258ff4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.0/quartermaster-0.8.0-linux-arm64.tar.gz"
      sha256 "1b4c9429211e82bb416676e2a60f8fccf60f5d3eab06c184218e42f4b44ab2e0"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.8.0/quartermaster-0.8.0-linux-x86_64.tar.gz"
      sha256 "a8f07750097959008175fb4d8df6a1ef9d8bbabd19ebed1f0688b964992f9d15"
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
