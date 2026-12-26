class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.2.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.2.0/muxgate_0.2.0_darwin_arm64.tar.gz"
      sha256 "df3983ac5700974b29d36817da09a8a9ed977bcf55938a5485d5b43122c870bc"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.2.0/muxgate_0.2.0_darwin_amd64.tar.gz"
      sha256 "13b545c55019641ded66af27aebbc6de9eb6c8c12295eeb5063a976f1dab26df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.2.0/muxgate_0.2.0_linux_arm64.tar.gz"
      sha256 "1637f3f6d0b07dadf274dcadf0d3faa3d3c360f4cef5411d30fb32910d89e7fe"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.2.0/muxgate_0.2.0_linux_amd64.tar.gz"
      sha256 "977bd06f0096720865fe0747db0b79a50bf2c910d63a82de90a3b7879ecb18a6"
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
