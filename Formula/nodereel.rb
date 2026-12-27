class Nodereel < Formula
  desc "Local-first multimodal node workflow OS, SQLite CAS engine & MCP"
  homepage "https://xixihhhh.github.io/nodereel/"
  url "https://github.com/xixihhhh/nodereel/releases/download/v0.4.0/nodereel-0.4.0.tgz"
  sha256 "4c15034734a4d660ac41e42668b58bf8c03147033866d58b0960dda6437d6a07"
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
