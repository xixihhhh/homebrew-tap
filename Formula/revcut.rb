class Revcut < Formula
  desc "Merge subtitle and dub revisions across multilingual timelines"
  homepage "https://xixihhhh.github.io/revcut/"
  url "https://github.com/xixihhhh/revcut/releases/download/v0.4.1/revcut-0.4.1.tgz"
  sha256 "8fe8249d4693ae49b01b57a8b8ede6ba8ece45167d52c23697ff47945302f12f"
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
