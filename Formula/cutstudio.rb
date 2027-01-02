class Cutstudio < Formula
  desc "WebGPU + WebCodecs 4K browser NLE, Live AI MCP bridge & 14 tools"
  homepage "https://xixihhhh.github.io/cutstudio/"
  url "https://github.com/xixihhhh/cutstudio/releases/download/v1.0.0/cutstudio-1.0.0.tgz"
  sha256 "f27b65c5b690bc9f2c60265e3caf22d3b2cec01eff1a8a8ad43877b03806262f"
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
