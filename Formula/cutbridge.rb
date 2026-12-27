class Cutbridge < Formula
  desc "Universal NLE timeline converter, conform engine & MCP server"
  homepage "https://xixihhhh.github.io/cutbridge/"
  url "https://github.com/xixihhhh/cutbridge/releases/download/v0.6.0/cutbridge-0.6.0.tgz"
  sha256 "642ab90252e1d811ecdb8891ac555b29c2caf176c88b276d41b9278fb33163b8"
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
