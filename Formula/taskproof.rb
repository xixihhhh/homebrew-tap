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

  resource "npm-lock" do
    url "https://raw.githubusercontent.com/xixihhhh/taskproof/v0.1.0/package-lock.json"
    sha256 "d9aa11878b4a535a9016c9eb5537ff3ed3ec0162443154276e7e636e8b54b11b"
  end

  def install
    resource("npm-lock").stage buildpath
    system "npm", "ci", "--omit=dev", *std_npm_args(prefix: false)
    libexec.install "dist", "examples", "node_modules", "package.json", "skills", "src"
    bin.install_symlink libexec/"dist/src/cli/index.js" => "taskproof"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/taskproof --version")
    assert_match "false-success", shell_output("#{bin}/taskproof demo")
  end
end
