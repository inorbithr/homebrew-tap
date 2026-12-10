# Written by scripts/formula.sh for ahto 0.2.2-rc.1; regenerated on every release, not edited by hand.
class Ahto < Formula
  desc "Ask questions of your code with SQL: crawl git repositories into a local lake"
  homepage "https://ahto.dev"
  license "Apache-2.0"

  depends_on "git" # crawl runs git

  on_macos do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2-rc.1/ahto-darwin-arm64.tar.gz"
      sha256 "5274f4e0db7391860ff2cf388debf9541eeb9e11c3adbb2cf21cc166cd1b2169"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2-rc.1/ahto-darwin-amd64.tar.gz"
      sha256 "1f0f81fe08553332f64a0fcc94069dec87e230955d8ef4c8a211b8a8e589b6bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2-rc.1/ahto-linux-arm64.tar.gz"
      sha256 "bcdd036f6b57c4a87f1ac9d99951ca31bea1d8aa2f5d160383322de61de18c54"
    end
    on_intel do
      url "https://github.com/inorbithr/ahto/releases/download/v0.2.2-rc.1/ahto-linux-amd64.tar.gz"
      sha256 "2e124ba94c15296f94ca414f95996b7aca5e028eb1a29c084a2023bc4da095b3"
    end
  end

  def install
    bin.install "ahto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ahto --version")
  end
end
