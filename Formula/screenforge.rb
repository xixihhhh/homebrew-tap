class Screenforge < Formula
  desc "Cross-platform screen studio with spring auto-zoom NLE, FFmpeg & MCP"
  homepage "https://xixihhhh.github.io/screenforge/"
  url "https://github.com/xixihhhh/screenforge/releases/download/v0.2.0/screenforge-0.2.0.tgz"
  sha256 "59aa5f5d21b2b750b89eee2530f4e091097bbd26b32aa78a0b2067998bfbc14a"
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
