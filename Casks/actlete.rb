cask "actlete" do
  version "0.6.0"
  sha256 "e7fe90e9b74f98e1d1675d99b5a575fa9e8ba4a102df366e1ecf5439eada4d5b"

  url "https://github.com/crljnlabs/homebrew-tap/releases/download/desktop-v#{version}/actlete-v#{version}-macos-arm64.dmg"
  name "actlete"
  desc "Plan and log strength and endurance training"
  homepage "https://crljnlabs.com/en/actlete/"

  # Apple silicon only: there is no Intel build.
  depends_on arch: :arm64
  depends_on :macos

  app "actlete.app"

  zap trash: "~/Library/Application Support/actlete"
end
