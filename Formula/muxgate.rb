class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.7.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.1/muxgate_0.7.1_darwin_arm64.tar.gz"
      sha256 "4b376e04b6f4a1060cbfd509068283703f04d35a29e5c269821df5c656b1da81"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.1/muxgate_0.7.1_darwin_amd64.tar.gz"
      sha256 "b87c9394ca3eb8bf9e347f4f7b17d259c53975d5efb1c498c90a8084574b5c10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.1/muxgate_0.7.1_linux_arm64.tar.gz"
      sha256 "fb5122887129749d2d7b95173cc26cb3f4c3476a8e1a3b2fccba0434558c7286"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.1/muxgate_0.7.1_linux_amd64.tar.gz"
      sha256 "1d479afe54cf7ebb676f49d800fb20ae7d43e019ac90617927419153c44b9905"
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
