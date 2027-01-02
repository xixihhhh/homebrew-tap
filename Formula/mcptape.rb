class Mcptape < Formula
  desc "Token-Diet proxy, Config Doctor, policy firewall & DevTools for MCP"
  homepage "https://xixihhhh.github.io/mcptape/"
  url "https://github.com/xixihhhh/mcptape/releases/download/v0.6.0/mcptape-0.6.0.tgz"
  sha256 "b64912efec735193560210eb7b2711cc9c2ab32dcbae1a1936868ed1633dc293"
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
