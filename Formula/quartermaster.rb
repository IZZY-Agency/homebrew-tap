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
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.4/quartermaster-0.7.4-macos-arm64.tar.gz"
      sha256 "e8678cb11799ef5caf3e268ff0274df82d0d2f8ac955a913201f5ce4324db2c3"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.4/quartermaster-0.7.4-macos-x86_64.tar.gz"
      sha256 "1095963f90a321b830dc4a3c5a6ca61ae330ea352c00b2d9e50ec25d36fcb845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.4/quartermaster-0.7.4-linux-arm64.tar.gz"
      sha256 "2d110f98e9194850ffaac11c33a02d24d295dcd815be80fd76bdfd98a96d696c"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/quartermaster/releases/download/v0.7.4/quartermaster-0.7.4-linux-x86_64.tar.gz"
      sha256 "d9dc2192a3107697ea30e319b8a8dc520d1a005da61191b863a0516a2aa26c82"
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
