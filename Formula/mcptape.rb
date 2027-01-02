class Mcptape < Formula
  desc "12-rule MCP security firewall, SkillGate auditor, proxy & DevTools"
  homepage "https://xixihhhh.github.io/mcptape/"
  url "https://github.com/xixihhhh/mcptape/releases/download/v0.7.0/mcptape-0.7.0.tgz"
  sha256 "bf885c44d33af3d75a027561f2d60276e16c413aa1a627213765012676928c53"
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
