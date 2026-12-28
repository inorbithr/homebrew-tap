# Written by scripts/formula.sh for ahto 0.2.13; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.13/ahto-darwin-arm64.tar.gz"
      sha256 "f15ee571fed3843bd60431dd7377c7d65a34250a92c23275e05c73d3e848bf73"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.13/ahto-darwin-amd64.tar.gz"
      sha256 "1a358dc72fb21ccbde9975e001bb5e64c32a5fcad8465eb9015337a942adc477"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.13/ahto-linux-arm64.tar.gz"
      sha256 "a22b5264de1c5e516f15e2f802fa1141e887ed7e975e90df548edd97d48d1b9d"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.13/ahto-linux-amd64.tar.gz"
      sha256 "9fbf8e4e596dae6e8588cd6e2c67e7e538b75197f12d8842dd8a0cefa73fc885"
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
