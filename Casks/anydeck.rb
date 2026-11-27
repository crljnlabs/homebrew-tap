cask "anydeck" do
  version "0.1.0"
  sha256 "9a30959095aa10dd73a3ff3aa4e5aeb946f8cf16632022401ff58443101f2097"

  url "https://github.com/crljnlabs/homebrew-tap/releases/download/anydeck-v#{version}/anydeck-v#{version}-macos-arm64.dmg",
      verified: "github.com/crljnlabs/homebrew-tap/"
  name "Anydeck"
  desc "Map signals from custom input devices to actions on your computer"
  homepage "https://crljnlabs.com/en/anydeck/"

  # Apple silicon only: there is no Intel build.
  depends_on arch: :arm64
  depends_on :macos

  app "Anydeck.app"

  zap trash: [
    "~/Library/Application Support/anydeck",
    "~/Library/Preferences/com.crljnlabs.anydeck.plist",
  ]
end
