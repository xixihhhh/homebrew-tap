class Uiproof < Formula
  desc "Visual verification CLI & MCP server for AI coding agents"
  homepage "https://xixihhhh.github.io/uiproof/"
  url "https://github.com/xixihhhh/uiproof/releases/download/v0.4.0/uiproof-0.4.0.tgz"
  sha256 "5b693be371a9f06570bb394caf691cc778d6d92fd41b7a218831912d59720af7"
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
