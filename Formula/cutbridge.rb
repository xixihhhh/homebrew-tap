class Cutbridge < Formula
  desc "Convert editing timelines and report missing media and conversion losses"
  homepage "https://xixihhhh.github.io/cutbridge/"
  url "https://github.com/xixihhhh/cutbridge/releases/download/v0.7.0/cutbridge-0.7.0.tgz"
  sha256 "24422019419857e77f910c98a81119bf78bb8319ca1cd3b6d8c47da46d39afeb"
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

    matrix = JSON.parse(shell_output("#{bin}/cutbridge conformance run --json"))
    assert_equal "cutbridge.conformance.v1", matrix.fetch("schema")
    assert_equal version.to_s, matrix.fetch("version")
    assert_equal 0, matrix.fetch("errors")
    assert_operator matrix.dig("summary", "total"), :>=, 50
    assert_equal matrix.dig("summary", "total"), matrix.fetch("cases").length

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
