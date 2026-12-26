cask "hotclip" do
  arch arm: "arm64"

  version "0.39.0"
  sha256 "4d7996bc503cdc92c82558e373669e384302827ac17629e619a2a51dd6a29406"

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
    HotClip is currently ad-hoc signed (no Apple Developer ID notarization yet).
    If macOS Gatekeeper blocks the first launch, either:
      1. Right-click /Applications/HotClip.app and choose "Open", or
      2. Run: xattr -cr /Applications/HotClip.app
  EOS
end
