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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.2/quartermaster-0.7.2-macos-arm64.tar.gz"
      sha256 "501d1f7485ac1bbe154a2e7366c8c41977575baa141488b42dbb030f4bbf6b1b"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.2/quartermaster-0.7.2-macos-x86_64.tar.gz"
      sha256 "e59ef98e145c061669a456cb424360746337b48a42823210ed68daa6914593b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.2/quartermaster-0.7.2-linux-arm64.tar.gz"
      sha256 "35e556b51796421e01520c611d983ca2e56fa3b4109f05eec616e63d2730d785"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.2/quartermaster-0.7.2-linux-x86_64.tar.gz"
      sha256 "591e89b31e2f957ea0b631265ac370638ae7cc3ccfe98fc7b053796538f8fe77"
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
