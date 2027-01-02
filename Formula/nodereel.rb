class Nodereel < Formula
  desc "Local-first multimodal node workflow OS, SQLite CAS engine & MCP"
  homepage "https://xixihhhh.github.io/nodereel/"
  url "https://github.com/xixihhhh/nodereel/releases/download/v0.7.1/nodereel-0.7.1.tgz"
  sha256 "cc71e4862a401efaf0199f9e616d5054fd02aba9cab6ab5ca07aaa58308fbd3a"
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
    assert_match version.to_s, shell_output("#{bin}/nodereel --version")
  end
end
