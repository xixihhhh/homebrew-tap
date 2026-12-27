class Cutbridge < Formula
  desc "Universal NLE timeline converter, conform engine & MCP server"
  homepage "https://xixihhhh.github.io/cutbridge/"
  url "https://github.com/xixihhhh/cutbridge/releases/download/v0.4.0/cutbridge-0.4.0.tgz"
  sha256 "ed766ffb6c1fd9cdc6b0819250ce1ce39d1d731433ea749f85e82003b71b19b9"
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
