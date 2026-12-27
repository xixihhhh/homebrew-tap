class Screenforge < Formula
  desc "Cross-platform screen studio with spring auto-zoom NLE, FFmpeg & MCP"
  homepage "https://xixihhhh.github.io/screenforge/"
  url "https://github.com/xixihhhh/screenforge/releases/download/v0.4.0/screenforge-0.4.0.tgz"
  sha256 "05507cce31f2de4414cae76d1aa58b3f3f702629c710748fce9fa6f155f5a286"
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
