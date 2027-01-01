# Written by scripts/formula.sh for ahto 0.2.21; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.21/ahto-darwin-arm64.tar.gz"
      sha256 "98d79e551a9267f432cfd49a1c01f557648b0dd9b9c99c74a7e6d629f7a01192"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.21/ahto-darwin-amd64.tar.gz"
      sha256 "e4c91f12f1faa0918955c5d381eb221e8bdb14c89dd4ea0a2729e59dd811d5a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.21/ahto-linux-arm64.tar.gz"
      sha256 "e5b986d1df45b036e2af68308ab147136a5a7ed1fa5048ded630a855d46df205"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.21/ahto-linux-amd64.tar.gz"
      sha256 "3c1cf3602513c396279344eaf1f0a4a5b5780e229f4d163ae8a3340970e95b1c"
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
