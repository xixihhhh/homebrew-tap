cask "hotclip" do
  arch arm: "arm64"

  version "0.41.1"
  sha256 "2340e211706a102df30f111225bcbfa9f011e94bc28cd46fbb59d99a7ebcb8a7"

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
    If Gatekeeper blocks launch, review the warning before proceeding.
  EOS
end
