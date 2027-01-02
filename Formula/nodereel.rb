class Nodereel < Formula
  desc "Local-first multimodal node workflow OS, SQLite CAS engine & MCP"
  homepage "https://xixihhhh.github.io/nodereel/"
  url "https://github.com/xixihhhh/nodereel/releases/download/v0.7.0/nodereel-0.7.0.tgz"
  sha256 "9eecc49c5e23db1f1743caec6cc0036920d6335676a8036e957b0ff627e88a4b"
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
