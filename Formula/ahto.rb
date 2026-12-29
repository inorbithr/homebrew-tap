# Written by scripts/formula.sh for ahto 0.2.19; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.19/ahto-darwin-arm64.tar.gz"
      sha256 "3ea65a9b681e7f8d790f4afc3417083ace81f8a526c143d1cedc2dbc8a388515"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.19/ahto-darwin-amd64.tar.gz"
      sha256 "8c6e4b2991f1af4d510ca2a804193ec955e1f70c3582818030830e931c728def"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.19/ahto-linux-arm64.tar.gz"
      sha256 "a04e392aa9eb98ac131eca09f849d0935ab1c279cf4785e17623888feb7bf320"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.19/ahto-linux-amd64.tar.gz"
      sha256 "aad60e160a399b19b0ddb900257050f12372466dc34e832a69753b7626470756"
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
