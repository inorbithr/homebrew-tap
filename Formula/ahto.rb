# Written by scripts/formula.sh for ahto 0.2.18; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.18/ahto-darwin-arm64.tar.gz"
      sha256 "cdbd0d1e4b07446b971c82d84ad9f418d90cddbb30a5e9b868390b6a7db4fac0"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.18/ahto-darwin-amd64.tar.gz"
      sha256 "46e239e451af398ec0acf1a30d06584a4c3d7d4524eb462b9efd1729d0391e9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.18/ahto-linux-arm64.tar.gz"
      sha256 "398d00d8d609885a6fe78d305952926becd7298063754df76369a1bb12b599d0"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.18/ahto-linux-amd64.tar.gz"
      sha256 "322f67f39f0f6fddcfbaee0fd966f665c3328852567c5e5c5fa07c69604cab0d"
    end
  end

  def install
    bin.install "ahto"
    # Homebrew keeps LICENSE and NOTICE by itself.
    prefix.install "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
