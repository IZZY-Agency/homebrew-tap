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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.0/quartermaster-0.7.0-macos-arm64.tar.gz"
      sha256 "9004b3312413dc07f6071614db283d60668af03032591fa8e17d23fa13b6fcf6"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.0/quartermaster-0.7.0-macos-x86_64.tar.gz"
      sha256 "a6a7293337bf82be07f1842d69589a0c7415a18dae1aba6907e953e217cc8d96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.0/quartermaster-0.7.0-linux-arm64.tar.gz"
      sha256 "ff5c0010b84d11a77db81c7884bdde9acb6654fec550a62e9fe9655c3f2636d0"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.0/quartermaster-0.7.0-linux-x86_64.tar.gz"
      sha256 "641f82cd777887baff799aef722e0eae99a33e3cfa90c87bcc7aa0d6c8eafb4c"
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
