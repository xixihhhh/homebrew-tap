class Taskproof < Formula
  desc "Verify software tasks against saved state and action evidence"
  homepage "https://xixihhhh.github.io/taskproof/"
  url "https://github.com/xixihhhh/taskproof/releases/download/v0.2.0/taskproof-0.2.0.tgz"
  sha256 "0ae4043cea3fcc6887d4dc9e54d8f52be05b5b7a4e2872af0feff70d464990be"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  resource "npm-lock" do
    url "https://raw.githubusercontent.com/xixihhhh/taskproof/v0.2.0/package-lock.json"
    sha256 "4cff642352f1d2beab13c0ec1a677bb6157d7b06e9b3a83d0bc89155eb0dae4a"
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
