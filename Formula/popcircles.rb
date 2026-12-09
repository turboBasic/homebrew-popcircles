class Popcircles < Formula
  desc "Population search and circle maps for PopCircles"
  homepage "https://github.com/turboBasic/PopCircles"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.1/popcircles-aarch64-apple-darwin.tar.gz"
      sha256 "d2aa93aa40f180c7d91a15fd102989d669e19dafb9ee0f5b4ac30d403feb1c28"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.1/popcircles-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "135e78604c6de6cf540b30d9acf6c73cb51cc5ce5a38a9634d9915673aca2da9"
    end
  end

  preserve_rpath

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/popcircles --version")
    assert_predicate prefix/"libexec/popcircles-python/popcircles-python", :executable?
    assert_predicate prefix/"share/popcircles/data/registry.toml", :file?
  end
end
