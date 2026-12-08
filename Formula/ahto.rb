# Written by scripts/formula.sh for ahto 0.2.1-rc.1; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1-rc.1/ahto-darwin-arm64.tar.gz"
      sha256 "927b89b128e8eafb2b279a98b47baf7f731e07426c56610700d28accdaba3d50"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1-rc.1/ahto-darwin-amd64.tar.gz"
      sha256 "2612398a9c3a795161b3900114f5bef78dafc953f8d3cb378fd8325efb6ea664"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1-rc.1/ahto-linux-arm64.tar.gz"
      sha256 "71d260fd180cc4cfaa6606a0ad9706092cfca851ca6b266446f274b716a42c47"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.1-rc.1/ahto-linux-amd64.tar.gz"
      sha256 "817a055713208b3cffb1b6972ebd3869d3b13913bd35476824049debcc2d19e1"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
