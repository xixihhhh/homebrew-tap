class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.5.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.5.0/muxgate_0.5.0_darwin_arm64.tar.gz"
      sha256 "5dcda9819c0a5fef35c9eed2cc0b51c4c420d63a2440397cbeeccd52842e9c02"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.5.0/muxgate_0.5.0_darwin_amd64.tar.gz"
      sha256 "af969c181a619ba227f04404745cddc38a718e8fe2faa0449629e17123ace3f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.5.0/muxgate_0.5.0_linux_arm64.tar.gz"
      sha256 "859a836d480866ab968a8bce123e4a89abade996d51d4e7be0b9a173155d5d2e"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.5.0/muxgate_0.5.0_linux_amd64.tar.gz"
      sha256 "49851007160da9674badc302951ffab132c2921f578a676bbedbcf16be18d329"
    end
  end

  def install
    bin.install "muxgate"
    pkgshare.install "muxgate.example.yaml" if File.exist?("muxgate.example.yaml")
  end

  def caveats
    <<~EOS
      To launch the local SSE console in zero-spend dry-run mode:
        muxgate serve --mode dry-run

      An example configuration file is installed at:
        #{opt_pkgshare}/muxgate.example.yaml
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/muxgate version")
  end
end
