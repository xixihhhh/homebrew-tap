class Revcut < Formula
  desc "Merge subtitle and dub revisions across multilingual timelines"
  homepage "https://xixihhhh.github.io/revcut/"
  url "https://github.com/xixihhhh/revcut/releases/download/v0.3.0/revcut-0.3.0.tgz"
  sha256 "282077140b528b044fd20e890a50cb29837c8d74770a0b3b5f7df22e0bcf10c5"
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
