class Beatdeck < Formula
  desc "Audio-beat-driven motion video engine, 12 templates & MCP"
  homepage "https://xixihhhh.github.io/beatdeck/"
  url "https://github.com/xixihhhh/beatdeck/releases/download/v0.2.0/beatdeck-0.2.0.tgz"
  sha256 "19d1c35f314127c18fe8ed554e979dbdbc634feed35ab338a53e4d7dec9d34cd"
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
    assert_operator templates.length, :>=, 12
  end
end
