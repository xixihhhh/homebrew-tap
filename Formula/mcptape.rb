class Mcptape < Formula
  desc "Token-Diet proxy, Config Doctor, policy firewall & DevTools for MCP"
  homepage "https://xixihhhh.github.io/mcptape/"
  url "https://github.com/xixihhhh/mcptape/releases/download/v0.4.0/mcptape-0.4.0.tgz"
  sha256 "8c85c640399502839f086203203c5d8c78dde4ee2442bd1b70bde1bb3d054049"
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
