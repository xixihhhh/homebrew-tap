class Beatdeck < Formula
  desc "Audio-beat-driven motion video engine, 8 templates & MCP"
  homepage "https://xixihhhh.github.io/beatdeck/"
  url "https://github.com/xixihhhh/beatdeck/releases/download/v0.1.0/beatdeck-0.1.0.tgz"
  sha256 "aaa89cd35fb018c4589f95aabbe7157f34af99044aaad57127bae591b04a68cb"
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
    assert_match version.to_s, shell_output("#{bin}/beatdeck --version")
    templates = JSON.parse(shell_output("#{bin}/beatdeck templates --json"))
    assert_operator templates.length, :>=, 8
  end
end
