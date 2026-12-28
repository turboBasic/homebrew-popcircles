class Popcircles < Formula
  desc "Population search and circle maps for PopCircles"
  homepage "https://github.com/turboBasic/PopCircles"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.7/" \
          "popcircles-candidate-aarch64-apple-darwin.tar.gz"
      sha256 "2e10a3835d37772b0b6a90b7424c4f364b1634af30dc3791824d8e69e3faabe1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.7/" \
          "popcircles-candidate-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bd5c584d64ed127ca41c02824f76addd16897ef8ecee579acecb8af32b13afd"
    end
  end

  preserve_rpath

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/popcircles --version")
    assert_predicate prefix/"libexec/python/bin/python3.14", :executable?
    assert_predicate prefix/"share/popcircles/data/registry.toml", :file?
  end
end
