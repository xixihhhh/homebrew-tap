class Cutbridge < Formula
  desc "Universal NLE timeline converter, conform engine & MCP server"
  homepage "https://xixihhhh.github.io/cutbridge/"
  url "https://github.com/xixihhhh/cutbridge/releases/download/v0.3.0/cutbridge-0.3.0.tgz"
  sha256 "337634bad61134ced30fa1dfd1db3f5f545af93053e4639e45ec6f254d1b1a12"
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
    assert_match version.to_s, shell_output("#{bin}/cutbridge --version")
  end
end
