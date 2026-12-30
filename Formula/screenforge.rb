class Screenforge < Formula
  desc "Cross-platform screen studio with spring auto-zoom NLE, FFmpeg & MCP"
  homepage "https://xixihhhh.github.io/screenforge/"
  url "https://github.com/xixihhhh/screenforge/releases/download/v0.5.0/screenforge-0.5.0.tgz"
  sha256 "b561bf9edb723e247b0cbf160654753fb416848d69893a1dddb9e25cd2f56141"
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
