# Written by scripts/formula.sh for ahto 0.2.9; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.9/ahto-darwin-arm64.tar.gz"
      sha256 "99c82d53eb094186e31789fa498f4d617a7911c5b65f9fe0e6207e95ac738178"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.9/ahto-darwin-amd64.tar.gz"
      sha256 "782ef01104faf83939dd20e8b16228ac6afcfbc8bbedb0c7ff92bb1502399715"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.9/ahto-linux-arm64.tar.gz"
      sha256 "61a7f477155fa8a9ed3bf210962028cf23316df7786806c3fdd9f57f21dddee9"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.9/ahto-linux-amd64.tar.gz"
      sha256 "dca0c068d48bfa00aae5b9c448ba270f2770666ecd72980915ca1582beaee4d5"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
