# Written by scripts/formula.sh for ahto 0.2.20; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.20/ahto-darwin-arm64.tar.gz"
      sha256 "be76cde986e481295f91b9a033813b995090e72fa1e5bc60bf0f652b1d8bd489"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.20/ahto-darwin-amd64.tar.gz"
      sha256 "1560da7cd0d893253e4074f9622d3103ac61e0d229e9df9b9b4fa2c32bbfd637"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.20/ahto-linux-arm64.tar.gz"
      sha256 "8edaca7e40076bae660f7a19a0496197d874972cd2c90decd40709505a2811c8"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.20/ahto-linux-amd64.tar.gz"
      sha256 "dab9433d74a66707e1fc115978073f308f1c8bc86f53ffd6f0e4c138745044c9"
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
