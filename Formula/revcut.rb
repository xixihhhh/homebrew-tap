class Revcut < Formula
  desc "Merge subtitle and dub revisions across multilingual timelines"
  homepage "https://xixihhhh.github.io/revcut/"
  url "https://github.com/xixihhhh/revcut/releases/download/v0.1.0/revcut-0.1.0.tgz"
  sha256 "4a29a2b9469f1720ec0576aaa4c2152e524766501c1e648c241bf0e23c44686a"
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
