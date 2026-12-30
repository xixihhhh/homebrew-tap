class Nodereel < Formula
  desc "Local-first multimodal node workflow OS, SQLite CAS engine & MCP"
  homepage "https://xixihhhh.github.io/nodereel/"
  url "https://github.com/xixihhhh/nodereel/releases/download/v0.5.0/nodereel-0.5.0.tgz"
  sha256 "77f2778298935809a681978041b3e8594788b8fffff6243bafd89aa991c9f7e3"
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
