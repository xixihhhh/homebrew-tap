class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.7.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.2/muxgate_0.7.2_darwin_arm64.tar.gz"
      sha256 "7b73a3df25b52daa58462cf3b84253c49aa62882bf15b62a0b5a45405b869c50"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.2/muxgate_0.7.2_darwin_amd64.tar.gz"
      sha256 "b649ed0cb0e45dde35be42296df4c367430a35cbf630a36a0937146bae12b33d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.2/muxgate_0.7.2_linux_arm64.tar.gz"
      sha256 "d61edf7d8d12abe96164a2745839b16b72bc72b7cdd013475e8f8ba107be577d"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.2/muxgate_0.7.2_linux_amd64.tar.gz"
      sha256 "16e8178cf9b0d05be506af8a19da2af7bd4dff8e8144fb3822c58b37c0173c42"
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
