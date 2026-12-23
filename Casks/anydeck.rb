cask "anydeck" do
  version "0.5.1"
  sha256 "6ff9d813ff86396ca4ff3d6b7abd2ddc4e400cfbd19f439acdcd5bab5634f19b"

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
