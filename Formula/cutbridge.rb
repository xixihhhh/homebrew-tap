class Cutbridge < Formula
  desc "Convert editing timelines and report missing media and conversion losses"
  homepage "https://xixihhhh.github.io/cutbridge/"
  url "https://github.com/xixihhhh/cutbridge/releases/download/v0.6.1/cutbridge-0.6.1.tgz"
  sha256 "3fef668ffabf28a6a5ace4d13d7b21a246582ac88ef364a7f8b3fd3110d3dfac"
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
    assert_match version.to_s, shell_output("#{bin}/cutbridge --version")

    output = testpath/"handoff.fcpxml"
    system bin/"cutbridge", "convert", "--example", "hotclip", "--to", "fcpxml", "-o", output
    xml = output.read
    assert_equal 2, xml.scan("<asset-clip ").size
    assert_match '<title name="first"', xml
    assert_match '<title name="second"', xml

    # The sample describes an edit without shipping the source recording.
    inspect_sample = "#{bin}/cutbridge inspect --example hotclip --to manifest --json"
    refute JSON.parse(shell_output(inspect_sample)).fetch("mediaChecked")
    report = JSON.parse(shell_output("#{inspect_sample} --check-media --fail-on-red", 1))
    assert report.fetch("mediaChecked")
    assert_equal "red", report.dig("fidelityReport", "grade")
    issues = report.dig("lintReport", "issues")
    assert_includes issues.map { |issue| issue.fetch("ruleId") }, "offline-media"
  end
end
