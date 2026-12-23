# Written by scripts/formula.sh for ahto 0.2.11; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.11/ahto-darwin-arm64.tar.gz"
      sha256 "9cb593c70b097e0b7227989d7913efe4fa6fbc95ad1688cd4f6735d72539a9f3"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.11/ahto-darwin-amd64.tar.gz"
      sha256 "588e6d46f9da0f82789a91d2e280a95d2f3dc8964166070804fd5691adee05cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.11/ahto-linux-arm64.tar.gz"
      sha256 "8a97ae73437e84c7f2f8d65fc22ed763e26cbfeb82efdc7ea92f3ead5cc36857"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.11/ahto-linux-amd64.tar.gz"
      sha256 "f3f1566df60129727faf220fa2144b6a3ebb21d74c53384d9e20980cbcefe2f0"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
