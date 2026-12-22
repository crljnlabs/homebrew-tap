cask "anydeck" do
  version "0.3.0"
  sha256 "24c332eb3f9b76833e3cd33613333483dec9f414e7f9ed2355176604314cc598"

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
