cask "anydeck" do
  version "0.4.0"
  sha256 "50e023c15c5e2983b50c22e9a2c05bab94213010c1edaeff842de71cd758fc2e"

  url "https://github.com/crljnlabs/homebrew-tap/releases/download/anydeck-v#{version}/anydeck-v#{version}-macos-arm64.dmg"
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
