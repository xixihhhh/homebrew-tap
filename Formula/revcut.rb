class Revcut < Formula
  desc "Merge subtitle and dub revisions across multilingual timelines"
  homepage "https://xixihhhh.github.io/revcut/"
  url "https://github.com/xixihhhh/revcut/releases/download/v0.4.0/revcut-0.4.0.tgz"
  sha256 "246547d3fe585a9653fadd4d1490f6360301690f585849f8ddf9f43f999dd1fa"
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
    assert_match version.to_s, shell_output("#{bin}/revcut --version")
    system bin/"revcut", "demo", "--out", testpath/"sample"
    assert_path_exists testpath/"sample/plan.json"
  end
end
