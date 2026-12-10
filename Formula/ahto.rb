# Written by scripts/formula.sh for ahto 0.2.2; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2/ahto-darwin-arm64.tar.gz"
      sha256 "bf523a5d7062c0450768b2ce3c227f9e3eb5ef728bd50758d54f1fa08aed6157"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2/ahto-darwin-amd64.tar.gz"
      sha256 "d65ac38b95fa124cb036cef5e9e34c3259f60e445a682e4141ce6ad2a3d7964d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2/ahto-linux-arm64.tar.gz"
      sha256 "33fcbb24ea7eb191d4b91ded9ddde83234ea0946d506bf417558365f8fd2fae8"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2/ahto-linux-amd64.tar.gz"
      sha256 "1a6bdf5529797cd52415ab109b270828f1141662ffcec30b8078151866064c99"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
