cask "clipforge" do
  arch arm: "arm64"

  version "0.13.1"
  sha256 "7ba26c28339db4b6845a3b24cbc94568eee4d28ed54859149e9f522c0fd4b3bd"

  url "https://github.com/xixihhhh/clipforge/releases/download/v#{version}/ClipForge-#{version}-#{arch}.dmg",
      verified: "github.com/xixihhhh/clipforge/"
  name "ClipForge"
  desc "Local-first AI e-commerce and UGC short-video factory"
  homepage "https://xixihhhh.github.io/clipforge/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "ClipForge.app"

  zap trash: [
    "~/Library/Application Support/ClipForge",
    "~/Library/Caches/com.clipforge.app",
    "~/Library/Caches/com.clipforge.app.ShipIt",
    "~/Library/Logs/ClipForge",
    "~/Library/Preferences/com.clipforge.app.plist",
    "~/Library/Saved Application State/com.clipforge.app.savedState",
  ]

  caveats <<~EOS
    ClipForge is currently unsigned (no Apple Developer ID notarization yet).
    If macOS Gatekeeper blocks the first launch, either:
      1. Right-click /Applications/ClipForge.app and choose "Open", or
      2. Run: xattr -cr /Applications/ClipForge.app
  EOS
end
