# Written by scripts/formula.sh for ahto 0.2.14; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.14/ahto-darwin-arm64.tar.gz"
      sha256 "03d84216707b22d08894394cba348a1fd2ebbe37a94fdb6c7e15d03fdb8711d6"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.14/ahto-darwin-amd64.tar.gz"
      sha256 "65371f4caa80b6cb0127d0b6be12d345b0f07709f1be93e08cfe5b37f59e295f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.14/ahto-linux-arm64.tar.gz"
      sha256 "ef230f6fd7803c064a1fe93a251b8fd0a51b728b3257df9216cf844d1fb51f70"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.14/ahto-linux-amd64.tar.gz"
      sha256 "5cce2b234ce1e656f01065419aa33d667cdd4cb22bb827b1f224cc1bae971ded"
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
