cask "clipforge" do
  arch arm: "arm64"

  version "0.15.0"
  sha256 "b4b45d16b20e7b4e7f0aca8140e85f3933b1cc3ff036a141b8900ff2d9faec56"

  url "https://github.com/xixihhhh/clipforge/releases/download/v#{version}/ClipForge-#{version}-#{arch}.dmg"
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
