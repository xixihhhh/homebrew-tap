class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.4.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.4.0/muxgate_0.4.0_darwin_arm64.tar.gz"
      sha256 "b3448815e49c0e5e742d36946205a707a33a6078ae68bd6850936b647e7f8e68"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.4.0/muxgate_0.4.0_darwin_amd64.tar.gz"
      sha256 "a5bdbb1e38370422d73a9fc0b7ebf1ff0d8207e5a55531c4ab7e0a6a4aea3f96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.4.0/muxgate_0.4.0_linux_arm64.tar.gz"
      sha256 "bc0cd30b20f0952d2e879aa6cf5b957764495bf7698d98ac7d57a4f611a797be"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.4.0/muxgate_0.4.0_linux_amd64.tar.gz"
      sha256 "dbb2769a5a9c5487e57c22311ba12a5d4d4d3ace8e43dd1d8421ad00edf97d0d"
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
