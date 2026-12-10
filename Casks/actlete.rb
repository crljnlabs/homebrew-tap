cask "actlete" do
  version "0.2.0"
  sha256 "fd7324344b4e09154163939f3e9d355131d46403e4b8231a75ed627d50b50af1"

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
