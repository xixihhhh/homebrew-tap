class Muxgate < Formula
  desc "Async multimodal media gateway for AI video, image, and audio models"
  homepage "https://xixihhhh.github.io/muxgate/"
  version "0.7.3"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.3/muxgate_0.7.3_darwin_arm64.tar.gz"
      sha256 "13501cac4240e732816444708f0391afd674fd9becd87e9f9db9968b74c8cbd2"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.3/muxgate_0.7.3_darwin_amd64.tar.gz"
      sha256 "5ac2649b32786be5cff2cc86a9feab340fbaf424d56f1c57197c14d0fbe962f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.3/muxgate_0.7.3_linux_arm64.tar.gz"
      sha256 "b4bb2e97b6d5fccae16751bd2edf45029a34e6c55700a21fdaa4b33c5f186ed8"
    end
    on_intel do
      url "https://github.com/xixihhhh/muxgate/releases/download/v0.7.3/muxgate_0.7.3_linux_amd64.tar.gz"
      sha256 "b79f67b2cce788d6647d1c9e79ea0e88a98033678f5a65296f0688e4f840fd11"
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
