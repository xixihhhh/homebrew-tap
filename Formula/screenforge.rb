class Screenforge < Formula
  desc "Cross-platform screen studio with spring auto-zoom NLE, FFmpeg & MCP"
  homepage "https://xixihhhh.github.io/screenforge/"
  url "https://github.com/xixihhhh/screenforge/releases/download/v0.5.1/screenforge-0.5.1.tgz"
  sha256 "c077359f99ddc710d740c9f6d42814305b1e655431abd3f81be4212ab48b0d21"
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
