# Written by scripts/formula.sh for ahto 0.2.3; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  version "0.2.3" # explicit: Homebrew would read 64 from ahto-linux-arm64 in a pre-release URL (#1436)
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.3/ahto-darwin-arm64.tar.gz"
      sha256 "eff3d2ec12e74897f95b855c44708862a5e843ffd3b9f2e9fa50edc603fd7a98"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.3/ahto-darwin-amd64.tar.gz"
      sha256 "92378097eaa1b2ed0f0fcf1c4c2a75be4861cfff705185f9cfb6dc1d9bf7d4fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.3/ahto-linux-arm64.tar.gz"
      sha256 "ef89abeae4531efaeae4ae7355a150de5605b0489eac3fbafd0049eee047c6c5"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.3/ahto-linux-amd64.tar.gz"
      sha256 "9ea921b04dcf80377ae7c8ff422b65bb7bd49211c25ccc82dc340ce00e46c7ce"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
