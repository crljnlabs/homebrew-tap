cask "anydeck" do
  version "0.2.1"
  sha256 "e6b47abebc8d78f8ed4b020341ec2b2ee7c33141406fe07f902f8a1ee3885361"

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
