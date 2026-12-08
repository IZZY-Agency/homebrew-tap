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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.3/quartermaster-0.6.3-macos-arm64.tar.gz"
      sha256 "1d0149c35734087408464ed0e4d0b7e13138e62fe83629b6e021b7d09cf4b1df"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.3/quartermaster-0.6.3-macos-x86_64.tar.gz"
      sha256 "2b927878573b8fb80b2423ee44eed5e14fb9735b679bb2c0408a3f0628a3ac49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.3/quartermaster-0.6.3-linux-arm64.tar.gz"
      sha256 "0c20af880edd71008e2306e8f1957cc4e32c37ff065a4f2f9e685e75c3b316a7"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.6.3/quartermaster-0.6.3-linux-x86_64.tar.gz"
      sha256 "3bdc3fbc810faf419669982e5fc59132e40db0850322da04921c8594bae9bf13"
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
