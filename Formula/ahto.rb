# Written by scripts/formula.sh for ahto 0.2.0; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.0/ahto-darwin-arm64.tar.gz"
      sha256 "f3074e83e37dfacd8d7cc4aa93e59dffccfaf19dc45a6cdbcb931b1cbc9512df"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.0/ahto-darwin-amd64.tar.gz"
      sha256 "6f122785f211c47608c7399744309e615ea6dde4dc14eb96062337da9942878a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.0/ahto-linux-arm64.tar.gz"
      sha256 "546c229522dc3707b99e1e637cfe297aa6c77522b84f224fcea0b0ab560085d7"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.0/ahto-linux-amd64.tar.gz"
      sha256 "78de853a7c1ef45c8e7a0f4708499b2bcd7aedb0f089577a40b92e0649ec34a8"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
