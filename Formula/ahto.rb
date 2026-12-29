# Written by scripts/formula.sh for ahto 0.2.17; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.17/ahto-darwin-arm64.tar.gz"
      sha256 "6ff5a7e43266236c676ece57f99e69c5726224c8ef11f0acc7e179e31b31a49e"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.17/ahto-darwin-amd64.tar.gz"
      sha256 "8b6a3880450ea1ca42b0c0906d9b7c4b54e29879fcc19b90a3abcfdf7e938fc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.17/ahto-linux-arm64.tar.gz"
      sha256 "959858c9f0111cc1c4741fa0570d0fef27de919004a2e9ff185456d2d9f0f355"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.17/ahto-linux-amd64.tar.gz"
      sha256 "7193ddb1aacf9cb8d19e685f6493f9d2630e8e455aaf8c4d8f6054360f3e96db"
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
