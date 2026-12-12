class Popcircles < Formula
  desc "Population search and circle maps for PopCircles"
  homepage "https://github.com/turboBasic/PopCircles"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.2/popcircles-aarch64-apple-darwin.tar.gz"
      sha256 "f354feddb5906d82ea9e155f550e571e04b3a4c326e9b5288df1d307cd556bc1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.2/popcircles-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af0218f1a22b141a84b1ddcab1071bbfca32091df0765410ff6c4c177768a977"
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
