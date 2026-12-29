# Written by scripts/formula.sh for ahto 0.2.15; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.15/ahto-darwin-arm64.tar.gz"
      sha256 "84802bd044abf11dfbe0ac817b0afd54e4b2ae6e8f19e6cbcfd9ba39706150a4"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.15/ahto-darwin-amd64.tar.gz"
      sha256 "249867a68bf09dc36b7df6e567e50ad4a4f77a1cdecbf0c9858dfe632ef1761b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.15/ahto-linux-arm64.tar.gz"
      sha256 "fd1b0fcdb93538543178c1d7cc800d589bd38498cfa94b62d2ff3a49a0bdebf9"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.15/ahto-linux-amd64.tar.gz"
      sha256 "3f2511ee2eaf7b9e3fd3ea0425646bdc1325dc7ec18608363673870e94e2c49a"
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
