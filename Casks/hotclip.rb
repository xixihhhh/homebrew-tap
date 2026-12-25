cask "hotclip" do
  arch arm: "arm64"

  version "0.38.1"
  sha256 "5fd14e362972d0f26d43537a11ec9d50da480052a2414b3a22a9fae33908591d"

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
