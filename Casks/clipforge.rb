cask "clipforge" do
  arch arm: "arm64"

  version "0.13.3"
  sha256 "1bee35be1414c8f985a68dd8f04c3c20d9df70a32223d4d615b977b7c28cabe7"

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
    This release has no verified Apple notarization.
    Check the release source and the DMG SHA-256 before opening the app.
    If Gatekeeper blocks launch, review the warning before proceeding.
  EOS
end
