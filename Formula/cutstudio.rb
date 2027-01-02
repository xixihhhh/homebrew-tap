class Cutstudio < Formula
  desc "Unified 6-stage AI video orchestrator, NLE studio & MCP"
  homepage "https://xixihhhh.github.io/cutstudio/"
  url "https://github.com/xixihhhh/cutstudio/releases/download/v0.1.0/cutstudio-0.1.0.tgz"
  sha256 "47bd38ff4ca0f18b52ca800a34c0d88ddd23a9339e7f3b15d8c11b4fc01b988f"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cutstudio --version")
    doctor = JSON.parse(shell_output("#{bin}/cutstudio doctor --json"))
    assert_equal version.to_s, doctor.fetch("cutstudioVersion")
  end
end
