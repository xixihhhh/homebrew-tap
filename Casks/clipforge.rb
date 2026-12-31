cask "clipforge" do
  arch arm: "arm64"

  version "0.19.1"
  sha256 "22f8a435c92ffcae3e725f32ff4e3ea80f6da616d75df5e2e4158b4425f26995"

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
    If Gatekeeper blocks launch, stop and check the publisher and source.
  EOS
end
