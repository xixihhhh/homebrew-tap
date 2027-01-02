class Orbitreel < Formula
  desc "Zero-Blender 3D product launch & keyframe camera choreography studio"
  homepage "https://xixihhhh.github.io/orbitreel/"
  url "https://github.com/xixihhhh/orbitreel/releases/download/v0.1.0/orbitreel-0.1.0.tgz"
  sha256 "9995848399568faa0a86602bd8619e1434572065f486959b87d74b1a3b692c5b"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "ffmpeg"
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orbitreel --version")
    presets = JSON.parse(shell_output("#{bin}/orbitreel presets --json"))
    assert_operator presets.length, :>=, 8
  end
end
