# Written by scripts/formula.sh for ahto 0.2.10; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.10/ahto-darwin-arm64.tar.gz"
      sha256 "6f24de323085084e46105456952fe3ad38e4c74dd9ff95c8b1402ec5bd27ef18"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.10/ahto-darwin-amd64.tar.gz"
      sha256 "a79447c7928bb98496a1a3fde1c7d2d6e50a7d05c879dd8f3394818df2a3936b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.10/ahto-linux-arm64.tar.gz"
      sha256 "b7364746d2799069873cbcc579e5d9a6e13aa1d7a9a24ff0e83d74aeac49bdc2"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.10/ahto-linux-amd64.tar.gz"
      sha256 "ca5641197fdf1efcf44f7e147ac1144d5d959867be59539e38f53a55dd123d1a"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
