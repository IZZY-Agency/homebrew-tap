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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.4/quartermaster-0.6.4-macos-arm64.tar.gz"
      sha256 "02be214722fccfed162a110c522eff7efb1f99eb484746533bc64a8756d0c164"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.4/quartermaster-0.6.4-macos-x86_64.tar.gz"
      sha256 "bdeab1ced4c0b6d1a1dca7e48d64a648ff3a7eccc822e8d17a1029e10e7b0539"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.4/quartermaster-0.6.4-linux-arm64.tar.gz"
      sha256 "440f144e13dd7feb30cd70fc00fc0367fe8d3b430c6283482e9055f49218b05e"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.4/quartermaster-0.6.4-linux-x86_64.tar.gz"
      sha256 "a385b5024536ff96069e65704c7b68c783cff31aa5a89fe4441ca5888935c259"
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
