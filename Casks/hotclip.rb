cask "hotclip" do
  arch arm: "arm64"

  version "0.39.1"
  sha256 "b105768fd1f0d7e82e7dda621b8bdfe636b397317b7e646bc780af88c54c27e1"

  url "https://github.com/xixihhhh/hotclip/releases/download/v#{version}/HotClip-#{version}-mac-#{arch}.dmg",
      verified: "github.com/xixihhhh/hotclip/"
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
    If Gatekeeper blocks launch, review the warning before proceeding.
  EOS
end
