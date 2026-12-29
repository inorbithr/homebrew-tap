# Written by scripts/formula.sh for ahto 0.2.16; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.16/ahto-darwin-arm64.tar.gz"
      sha256 "92eef08d4910498a25a2bdb4b191ad5f9afe9cf17bb96ca7becc1831389f7b3c"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.16/ahto-darwin-amd64.tar.gz"
      sha256 "5ab3a1e8ea59424544fa8ae10a48a055ddae10398aa7988a9211f8db3bfd21f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.16/ahto-linux-arm64.tar.gz"
      sha256 "a2996b042781123e9acf7785632881c3ef96bd4e7f40be79ac8178b8dec49156"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.16/ahto-linux-amd64.tar.gz"
      sha256 "d6618a69946eca7be994ea0e8e033ce2168ec831ff039bf160587c5c6a5cead5"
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
