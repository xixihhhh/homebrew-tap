class Dubforge < Formula
  desc "Local video translation, voice-cloning refs, lip-sync dubbing & MCP"
  homepage "https://xixihhhh.github.io/dubforge/"
  url "https://github.com/xixihhhh/dubforge/releases/download/v0.2.0/dubforge-0.2.0.tgz"
  sha256 "115fb9b8536fff8f2a4037c8d265e8c8728a69daeaee2a4ed61f6112dddff7cd"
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
    assert_match version.to_s, shell_output("#{bin}/dubforge --version")
    engines = JSON.parse(shell_output("#{bin}/dubforge engines --json"))
    assert_equal true, engines.fetch("ffmpegAvailable")
  end
end
