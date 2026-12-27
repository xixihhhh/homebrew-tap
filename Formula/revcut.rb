class Revcut < Formula
  desc "Merge subtitle and dub revisions across multilingual timelines"
  homepage "https://xixihhhh.github.io/revcut/"
  url "https://github.com/xixihhhh/revcut/releases/download/v0.2.0/revcut-0.2.0.tgz"
  sha256 "468f6686a4afb6a4cd150a679b3135ea7c891926b3aaf5f4cc0c8702839f62ff"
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
