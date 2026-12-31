class Nodereel < Formula
  desc "Local-first multimodal node workflow OS, SQLite CAS engine & MCP"
  homepage "https://xixihhhh.github.io/nodereel/"
  url "https://github.com/xixihhhh/nodereel/releases/download/v0.6.0/nodereel-0.6.0.tgz"
  sha256 "8e00eb4f46e1d94afd3a5a143fe03906ab02606bdafd24bf44f863d2872fb7a2"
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
