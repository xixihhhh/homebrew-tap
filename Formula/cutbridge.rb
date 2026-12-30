class Cutbridge < Formula
  desc "Convert editing timelines and report missing media and conversion losses"
  homepage "https://xixihhhh.github.io/cutbridge/"
  url "https://github.com/xixihhhh/cutbridge/releases/download/v0.7.1/cutbridge-0.7.1.tgz"
  sha256 "a42c2e96cab721c4ba375e88c1c5d9fdb33a90fb3c8f96d931a8a38f508691a6"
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
    cases = matrix.fetch("cases").to_h { |item| [item.fetch("id"), item] }
    assert_operator cases.length, :>=, 88
    assert_equal matrix.dig("summary", "total"), cases.length
    # The source clip ends at frame 50, before either sequence ends.
    { "tail-dissolve" => 59, "tail-gap" => 67 }.each do |id, frames|
      results = cases.fetch(id).fetch("results")
      assert_operator results.length, :>=, 5
      results.each do |result|
        assert_equal frames, result.fetch("readbackFrames")
        assert_includes %w[pass degraded], result.fetch("status")
      end
    end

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
