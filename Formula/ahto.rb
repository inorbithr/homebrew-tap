# Written by scripts/formula.sh for ahto 0.1.8; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.1.8/ahto-darwin-arm64.tar.gz"
      sha256 "58a27dc53e76b64a010761476e5ecb209bc03742cf21e9f9bbbe961b354976ae"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.1.8/ahto-darwin-amd64.tar.gz"
      sha256 "7e1e7a56a794b1b75ff325cfe28a4246dcc6dcca9a1d4a8fe4e2595608e94761"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.1.8/ahto-linux-arm64.tar.gz"
      sha256 "c7528a3a8879849a8c29c148b5274aad1f7961d902ce83b52055f989acf3fb47"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.1.8/ahto-linux-amd64.tar.gz"
      sha256 "a9492b7060eb605555e41ffcfb68a2db3411e38755a63fc1290e6dc5ebbc4ada"
    end
  end

  depends_on "git" # crawl runs git

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
