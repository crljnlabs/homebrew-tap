cask "actlete-admin" do
  version "0.2.0"
  sha256 "77dc563fc938edb2aeb153d6ef2bf83ca2cd8b0f1cd722b05d8a7ad65f6d6358"

  url "https://github.com/crljnlabs/homebrew-tap/releases/download/admin-v#{version}/actlete-admin-v#{version}-macos-arm64.dmg",
      verified: "github.com/crljnlabs/homebrew-tap/"
  name "actlete Admin"
  desc "Manage a self-hosted actlete backup server over SSH"
  homepage "https://crljnlabs.com/en/actlete/"

  # Apple silicon only: there is no Intel build.
  depends_on arch: :arm64
  depends_on :macos

  app "actlete Admin.app"

  zap trash: "~/Library/Application Support/actlete-admin"
end
