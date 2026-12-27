class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.6.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.6.0/muxgate_0.6.0_darwin_arm64.tar.gz"
      sha256 "acd35efbeddb1898b41b36d67bd433dc3a00037c1c75d2e86b6a7f3382a0fb16"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.6.0/muxgate_0.6.0_darwin_amd64.tar.gz"
      sha256 "a6d77297636f9e6a9ae0aa00061e6db0662d0395ce0721e65176e554998a57da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.6.0/muxgate_0.6.0_linux_arm64.tar.gz"
      sha256 "9469abfa0c78da86a77d092c00b5f07fe62ddce1fa8b14d1d3230f0cf3cdb450"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.6.0/muxgate_0.6.0_linux_amd64.tar.gz"
      sha256 "325cc84149459f76db1eaf4eae7aa9a9d48537e1989f00b50b41358dcda7d9b9"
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
