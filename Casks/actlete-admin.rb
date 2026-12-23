cask "actlete-admin" do
  version "0.5.0"
  sha256 "e10101cca982123afeb83c4f617215fcbf3cfa2c3b8940230a1bf41e074fcfdb"

  url "https://github.com/crljnlabs/homebrew-tap/releases/download/admin-v#{version}/actlete-admin-v#{version}-macos-arm64.dmg"
  name "actlete Admin"
  desc "Manage a self-hosted actlete backup server over SSH"
  homepage "https://crljnlabs.com/en/actlete/"

  # Apple silicon only: there is no Intel build.
  depends_on arch: :arm64
  depends_on :macos

  app "actlete Admin.app"

  zap trash: "~/Library/Application Support/actlete-admin"
end
