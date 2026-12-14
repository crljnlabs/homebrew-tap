cask "actlete" do
  version "0.3.0"
  sha256 "8ac3d1aa84852645dfde557de3f064b1c509b723406c2e7fc82ad1356e1d63af"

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
