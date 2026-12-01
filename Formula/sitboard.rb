class Sitboard < Formula
  desc "Live local board of your AI coding agents, their pull requests and checks"
  homepage "https://sitboard.com"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/IZZY-Agency/sitboard/releases/download/v1.0.0/sitboard-1.0.0-macos-arm64.tar.gz"
      sha256 "e93f9d6c3a0272d82784f80c25a9d63e1f7767757559471d174f39f96082eaf9"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/sitboard/releases/download/v1.0.0/sitboard-1.0.0-macos-x86_64.tar.gz"
      sha256 "f674257a6f7ba69baa1443a8bbadb480d327caa54086074243beb3ca289b8e89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/sitboard/releases/download/v1.0.0/sitboard-1.0.0-linux-arm64.tar.gz"
      sha256 "53e75da108db931979af3c5159f75336fd589f072a3d5efb8e326280e75b6440"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/sitboard/releases/download/v1.0.0/sitboard-1.0.0-linux-x86_64.tar.gz"
      sha256 "52f5b6314d1ef0b22529cec98307d98660d2e63ea47b73c20d5d1eb339c11491"
    end
  end

  def install
    bin.install "sitboard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sitboard --version")
  end
end
