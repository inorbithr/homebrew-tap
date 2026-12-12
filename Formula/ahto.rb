# Written by scripts/formula.sh for ahto 0.2.4; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.4/ahto-darwin-arm64.tar.gz"
      sha256 "10475e593651861b54b9716cf99ef49d00abf2c3961c144fbba29fd82ad7715b"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.4/ahto-darwin-amd64.tar.gz"
      sha256 "2b91764f432ce73d8a3412586d047d42950b5f033546f45cb82c5343c9950e65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.4/ahto-linux-arm64.tar.gz"
      sha256 "0dea21ada6c2cc93ad928638bfc8e12f4aebbe1451fd0e80bae449f248025404"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.4/ahto-linux-amd64.tar.gz"
      sha256 "46540adde6f0dd72c7d57042fdc0c19e03cf141ed6bf55c6221283e4bcc56030"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
