class Cutstudio < Formula
  desc "WebGPU + WebCodecs 4K browser NLE, Live AI MCP bridge & 14 tools"
  homepage "https://xixihhhh.github.io/cutstudio/"
  url "https://github.com/xixihhhh/cutstudio/releases/download/v1.1.0/cutstudio-1.1.0.tgz"
  sha256 "80d30c4452361745c0b2e29b22f9487be15ca04af985c12c5a541898b27a4018"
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
