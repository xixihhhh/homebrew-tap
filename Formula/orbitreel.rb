class Orbitreel < Formula
  desc "Zero-Blender 3D product launch & keyframe camera choreography studio"
  homepage "https://xixihhhh.github.io/orbitreel/"
  url "https://github.com/xixihhhh/orbitreel/releases/download/v0.2.0/orbitreel-0.2.0.tgz"
  sha256 "4391a5f63bbe9e891de32d6a3183027134edff82cddfcd513fa1a2048a35f536"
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
