class Taskproof < Formula
  desc "Verify software tasks against saved state and action evidence"
  homepage "https://xixihhhh.github.io/taskproof/"
  url "https://github.com/xixihhhh/taskproof/releases/download/v0.3.0/taskproof-0.3.0.tgz"
  sha256 "09b18b8183cfebe23eae87f8b4fa1d2587675df836dbdde8ce4f0fa3a1a25dbe"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  resource "npm-lock" do
    url "https://raw.githubusercontent.com/xixihhhh/taskproof/v0.3.0/package-lock.json"
    sha256 "207952ebcd0e94003b342373396182324da3534fdf190164f8f3cee57c9fdc4c"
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
