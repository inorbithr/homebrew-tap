# Written by scripts/formula.sh for ahto 0.2.12; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.12/ahto-darwin-arm64.tar.gz"
      sha256 "81384abc906e180470271cfabc3119df95fd21ccd665ea79c95012c2393b3b98"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.12/ahto-darwin-amd64.tar.gz"
      sha256 "833368f1ecabf8004401ee577f549cd0d53f6a0b69bc5f283a8d1e560796e2d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.12/ahto-linux-arm64.tar.gz"
      sha256 "d5bbffa16835154869e275340824734a8f98030af08e180b63ff302a02d7c64e"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.12/ahto-linux-amd64.tar.gz"
      sha256 "dd3efd1e22bf35950f5aedb54f22867ebfc9529e3d072c28eb31f0bfb5ce3ecb"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
