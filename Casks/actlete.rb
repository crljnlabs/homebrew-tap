cask "actlete" do
  version "0.4.0"
  sha256 "878804360a08235e87c7a00d61f5bf5ef1d6bab7a90aaa58b933b1f3e6cfd997"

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
