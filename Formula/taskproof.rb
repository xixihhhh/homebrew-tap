class Taskproof < Formula
  desc "Verify software tasks against saved state and action evidence"
  homepage "https://xixihhhh.github.io/taskproof/"
  url "https://github.com/xixihhhh/taskproof/releases/download/v0.1.0/taskproof-0.1.0.tgz"
  sha256 "f44dc37f37696b3a886f2539b6178ac6e92cc6fbae63685df64b565784d99b14"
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
    assert_match version.to_s, shell_output("#{bin}/taskproof --version")
    assert_match "false-success", shell_output("#{bin}/taskproof demo")
  end
end
