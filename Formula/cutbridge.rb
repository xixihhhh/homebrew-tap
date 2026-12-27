class Cutbridge < Formula
  desc "Universal NLE timeline converter, conform engine & MCP server"
  homepage "https://xixihhhh.github.io/cutbridge/"
  url "https://github.com/xixihhhh/cutbridge/releases/download/v0.5.0/cutbridge-0.5.0.tgz"
  sha256 "21b740947a209efedfec0407c41fd171d2e1d47d2a48f74d1a53c09169b781a0"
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
    assert_match version.to_s, shell_output("#{bin}/cutbridge --version")
  end
end
