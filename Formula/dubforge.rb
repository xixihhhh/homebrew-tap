class Dubforge < Formula
  desc "Local video translation, voice-cloning refs, lip-sync dubbing & MCP"
  homepage "https://xixihhhh.github.io/dubforge/"
  url "https://github.com/xixihhhh/dubforge/releases/download/v0.1.0/dubforge-0.1.0.tgz"
  sha256 "a69a936378da16a70aa44ec13d0fcee12a99fdf9c5e9f5e409b5aeb55a36cea9"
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
