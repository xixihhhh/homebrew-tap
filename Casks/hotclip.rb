cask "hotclip" do
  arch arm: "arm64"

  version "0.43.2"
  sha256 "ef5170e2737489b5614b5e451036c2fb4179fc41c21c3b31a289fe6cb96a4694"

  url "https://github.com/xixihhhh/hotclip/releases/download/v#{version}/HotClip-#{version}-mac-#{arch}.dmg"
  name "HotClip"
  desc "Local-first AI highlight clipper for podcasts, livestreams, and long videos"
  homepage "https://xixihhhh.github.io/hotclip/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "HotClip.app"

  zap trash: [
    "~/Library/Application Support/HotClip",
    "~/Library/Caches/com.hotclip.app",
    "~/Library/Caches/com.hotclip.app.ShipIt",
    "~/Library/Logs/HotClip",
    "~/Library/Preferences/com.hotclip.app.plist",
    "~/Library/Saved Application State/com.hotclip.app.savedState",
  ]

  caveats <<~EOS
    This release has no verified Apple notarization.
    Check the release source and the DMG SHA-256 before opening the app.
    If Gatekeeper blocks launch, stop and check the publisher and source.
  EOS
end
