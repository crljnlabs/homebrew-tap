cask "actlete-admin" do
  version "0.4.0"
  sha256 "4c81de572c6ba0ac9931eb26f5d48016bee8a89d5a88d5585619052ef6e025b4"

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
