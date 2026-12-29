class Popcircles < Formula
  desc "Population search and circle maps for PopCircles"
  homepage "https://github.com/turboBasic/PopCircles"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.8/" \
          "popcircles-candidate-aarch64-apple-darwin.tar.gz"
      sha256 "0d1268ab60b8b632df01536ade36658f78897ba1ff9065cf5760982d0374aac8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/turboBasic/PopCircles/releases/download/v0.4.8/" \
          "popcircles-candidate-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "991a253a64f86d00469f4698bcd725bba4f29259ddaea87ef10cb572120063ff"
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
