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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.5/quartermaster-0.7.5-macos-arm64.tar.gz"
      sha256 "caa7b89db3a1d4d26b2230c8ae5349428b116e241b753ea1b50e7511dab823a3"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.5/quartermaster-0.7.5-macos-x86_64.tar.gz"
      sha256 "cf2dda6ef073986eb5b28e20396a0c778033457895f31b108dddbed85b772e6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.5/quartermaster-0.7.5-linux-arm64.tar.gz"
      sha256 "9e68775f4b7381fc77014cdf483efda85392a8ccbe1fe9788d6c5adb353435f0"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.5/quartermaster-0.7.5-linux-x86_64.tar.gz"
      sha256 "96d4450d8c1b89388f98e9a301f28303e24cf847d3747e8228edccb1e7e5a001"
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
