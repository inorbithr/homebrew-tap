# Written by scripts/formula.sh for ahto 0.2.6; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.6/ahto-darwin-arm64.tar.gz"
      sha256 "09606068889ea0d91bb2a10e283711a4bced911a31a26e17c834e85269202f31"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.6/ahto-darwin-amd64.tar.gz"
      sha256 "55e3618b86a4ecd06fddec03f8a284c34314e0a545e168caf738b67b6f81369d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.6/ahto-linux-arm64.tar.gz"
      sha256 "3c3d5d47c97130c02642c844d46261442d43c63a424c1fd4b65103e4c79b58af"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.6/ahto-linux-amd64.tar.gz"
      sha256 "3fc271a731048579d2c634c07e5112e2fd866b2786681cf49aa0c0e01b6ebdfb"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
