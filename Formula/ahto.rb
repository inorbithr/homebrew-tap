# Written by scripts/formula.sh for ahto 0.2.8; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.8/ahto-darwin-arm64.tar.gz"
      sha256 "45d286edcce06000f1dadc9546d0b39499e9766b5bef350fc48149dc68bc8204"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.8/ahto-darwin-amd64.tar.gz"
      sha256 "350c864141ab25f8308b49d88693bf16ab515b0a2ddab2219578125c7b7126a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.8/ahto-linux-arm64.tar.gz"
      sha256 "8dc9de9c3689d665d2762090798e3fab7f937b6a7b7aeca269d590f948ae695b"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.8/ahto-linux-amd64.tar.gz"
      sha256 "622154049ae1db4613730513ce923f8bcf9f062ff211ac250bc50142cbbd5dba"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
