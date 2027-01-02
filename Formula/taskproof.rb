class Taskproof < Formula
  desc "Verify software tasks against saved state and action evidence"
  homepage "https://xixihhhh.github.io/taskproof/"
  url "https://github.com/xixihhhh/taskproof/releases/download/v0.3.1/taskproof-0.3.1.tgz"
  sha256 "15b889358c90ecfaef40b8a05f1610b6fbfed83e31d099576ecca55bc16c2189"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  resource "npm-lock" do
    url "https://raw.githubusercontent.com/xixihhhh/taskproof/v0.3.1/package-lock.json"
    sha256 "3c1ad14ce3aca3ac0a4e147d03f035471a0e79d378816c2ab209ceda0a80de70"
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
