class Uiproof < Formula
  desc "Visual verification CLI & MCP server for AI coding agents"
  homepage "https://xixihhhh.github.io/uiproof/"
  url "https://github.com/xixihhhh/uiproof/releases/download/v0.4.1/uiproof-0.4.1.tgz"
  sha256 "5b9b7f3480489d24ffe390e63a68ce7c51bf879c261052755ce70925f6e4e5d8"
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
    assert_match version.to_s, shell_output("#{bin}/uiproof --version")
  end
end
