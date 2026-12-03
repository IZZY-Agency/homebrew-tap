class LinkryptCli < Formula
  desc "CLI for linkrypt.sh end-to-end-encrypted sharing"
  homepage "https://linkrypt.sh/"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/IZZY-Agency/linkrypt/releases/download/cli-v1.0.2/linkrypt-aarch64-apple-darwin.tar.gz"
      sha256 "0ff1a445db3a36aec93a73cbbd673a6628b72c1074993030d563e7522a8cdb79"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/linkrypt/releases/download/cli-v1.0.2/linkrypt-x86_64-apple-darwin.tar.gz"
      sha256 "c16fe15f64bb7886290e66b67c8863c8610312223711b7bdc0f8282184af5cd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/IZZY-Agency/linkrypt/releases/download/cli-v1.0.2/linkrypt-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62c9540176d0e76bcb97deb503cc3f54c08b63daf84bcf3dbd88910cc60634b4"
    end
    on_intel do
      url "https://github.com/IZZY-Agency/linkrypt/releases/download/cli-v1.0.2/linkrypt-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d86d19e2c0453640a03623079bc43d2596fb37bd0617691062446dc6f6e1f844"
    end
  end

  def install
    bin.install "linkrypt"
    bin.install_symlink "linkrypt" => "lk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linkrypt --version")
  end
end
