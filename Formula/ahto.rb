# Written by scripts/formula.sh for ahto 0.2.5; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.5/ahto-darwin-arm64.tar.gz"
      sha256 "7d006c5189e6724081f66bfcfcec1ae1f768cda129a288871eb8959d5bf71728"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.5/ahto-darwin-amd64.tar.gz"
      sha256 "7b00bcb3692846d6ceb586f38a7f2134fe75d9e2698560ec3b5e6eabbf41eabb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.5/ahto-linux-arm64.tar.gz"
      sha256 "9d3d5fbc2c6f25b6e1891858c1920251648f88a1ce793b3b878f085d53f4aaf9"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.5/ahto-linux-amd64.tar.gz"
      sha256 "396b5ba6359a351285e91447c38f48253b69dfb0af1b4e94803cb405cdaf294d"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
