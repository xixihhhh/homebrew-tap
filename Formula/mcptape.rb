class Mcptape < Formula
  desc "Token-Diet proxy, Config Doctor, policy firewall & DevTools for MCP"
  homepage "https://xixihhhh.github.io/mcptape/"
  url "https://github.com/xixihhhh/mcptape/releases/download/v0.5.0/mcptape-0.5.0.tgz"
  sha256 "a93a431ccedee172748bef7d0ec7e0b565b79c0cdef613cb941edf836dd78d0e"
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
