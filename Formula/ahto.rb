# Written by scripts/formula.sh for ahto 0.2.1; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1/ahto-darwin-arm64.tar.gz"
      sha256 "212723d9c079a995061aa76471752df0d985fa2cf0628eca7136d196ab1b44c2"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1/ahto-darwin-amd64.tar.gz"
      sha256 "45d985466e18a4a60b9f42e620c18a89de943454aafebda38b177a42f92d819a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1/ahto-linux-arm64.tar.gz"
      sha256 "822f70a642ef53a9011472bedf0399b7f83875f2f779b2da667ea6b416429330"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1/ahto-linux-amd64.tar.gz"
      sha256 "cf1c255f037ddab985826419fa3ecc01afbe433d1980df8cbb8392abc1e76bd8"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
