class Popcircles < Formula
  desc "Population search and circle maps for PopCircles"
  homepage "https://github.com/turboBasic/PopCircles"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.0/popcircles-aarch64-apple-darwin.tar.gz"
      sha256 "e7459f1f3558e7a6c8d08020d7369e1b3f806c439ca9dbde0342916ae03fa6f3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.0/popcircles-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb4b5f792bbfc62992bf5c991da1ec6b9b9a10a7c45461d2e82849da2fa4a139"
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
