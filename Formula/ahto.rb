# Written by scripts/formula.sh for ahto 0.2.7; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.7/ahto-darwin-arm64.tar.gz"
      sha256 "f91e4ef130f69954a8047b6a8bec7c7767661843703a8760e584b559e4ce5ed5"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.7/ahto-darwin-amd64.tar.gz"
      sha256 "b470efa0aa462d25bd57a6be96db8b378635d043d8af50bc26f2b92843a79361"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.7/ahto-linux-arm64.tar.gz"
      sha256 "4c507a3752e27e89de4f593aeb5282f0b0c1da9d39da7cbe7a3ebd473e939ab6"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.7/ahto-linux-amd64.tar.gz"
      sha256 "fe1383fc4817f2a501c07f8d5d65f446c46c7e2d0f6103368da00e8ad4a7fa6b"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
