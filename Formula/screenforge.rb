class Screenforge < Formula
  desc "Screen studio with spring zoom, click spotlight, FFmpeg & MCP"
  homepage "https://xixihhhh.github.io/screenforge/"
  url "https://github.com/xixihhhh/screenforge/releases/download/v0.6.0/screenforge-0.6.0.tgz"
  sha256 "bd46859e27f2683ecb07118347bc4b66d4ff900db59d59e58d217c58e1e8a57f"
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
    assert_match version.to_s, shell_output("#{bin}/screenforge --version")
  end
end
