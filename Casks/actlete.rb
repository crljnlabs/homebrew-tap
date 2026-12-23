cask "actlete" do
  version "0.5.0"
  sha256 "bb0f9b6e9583d65030787c7ec040c425a687511eb9f256f41f2d8619876920bb"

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
