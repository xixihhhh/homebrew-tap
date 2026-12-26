class Mcptape < Formula
  desc "Token-Diet proxy, Config Doctor, policy firewall & DevTools for MCP"
  homepage "https://xixihhhh.github.io/mcptape/"
  url "https://github.com/xixihhhh/mcptape/releases/download/v0.3.0/mcptape-0.3.0.tgz"
  sha256 "d9bb4c05a33edaf9cda475c422d111f9448456c9d3c8d7a3e9a21322c918fd1f"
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
    assert_match version.to_s, shell_output("#{bin}/mcptape --version")
  end
end
