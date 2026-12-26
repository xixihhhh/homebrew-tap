class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.3.0/muxgate_0.3.0_darwin_arm64.tar.gz"
      sha256 "1e639c0369d6b7013520dfee1167c303d46a7ae97c79d7eb8ac00c9382cb93e4"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.3.0/muxgate_0.3.0_darwin_amd64.tar.gz"
      sha256 "64e60d0a832a7d9dd3cf24d970660e8ad232a3eed1120579475ab5bd93caac16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.3.0/muxgate_0.3.0_linux_arm64.tar.gz"
      sha256 "cb0da880049a16cf51854d70c5aaa5c3c124ac8628236717d26f56ecbd9fa045"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.3.0/muxgate_0.3.0_linux_amd64.tar.gz"
      sha256 "c179a7122095426cd73c397f68575986f0097b830499de76f8b0ab8ea472756f"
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
