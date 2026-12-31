class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.7.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.0/muxgate_0.7.0_darwin_arm64.tar.gz"
      sha256 "29d02807330cb2cec158903c5725d22b380f398ec8cfd28a7eb1b043fc73f539"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.0/muxgate_0.7.0_darwin_amd64.tar.gz"
      sha256 "016fc8b69f58ceb5f8f9d6e21daf99cd30b4d5a508cdce80d7780505a4d559d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.0/muxgate_0.7.0_linux_arm64.tar.gz"
      sha256 "d008fedf70eae2e1ef3fdd0b76274a2d68d979089d77216dea7b907ee57c6113"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.0/muxgate_0.7.0_linux_amd64.tar.gz"
      sha256 "f5e7e97054ad6a4f58bc04e6e6d381ac3776c486702c55794415dec1b631b599"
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
