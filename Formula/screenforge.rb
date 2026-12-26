class Screenforge < Formula
  desc "Cross-platform screen studio with spring auto-zoom NLE, FFmpeg & MCP"
  homepage "https://xixihhhh.github.io/screenforge/"
  url "https://github.com/xixihhhh/screenforge/releases/download/v0.1.0/screenforge-0.1.0.tgz"
  sha256 "e56c6db1d7d38289287e1dc622973f188cb68099ec0a974482dbe69bad4162b8"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/screenforge --version")
  end
end
