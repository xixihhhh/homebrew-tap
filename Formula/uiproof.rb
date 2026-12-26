class Uiproof < Formula
  desc "Visual verification CLI & MCP server for AI coding agents"
  homepage "https://xixihhhh.github.io/uiproof/"
  url "https://github.com/xixihhhh/uiproof/releases/download/v0.3.0/uiproof-0.3.0.tgz"
  sha256 "4e5a816a5dee82ce1cc28944d3681c09d4b7997794b4c747be1e143345027c16"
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
