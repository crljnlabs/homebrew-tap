cask "git-cowork" do
  version "0.1.9"
  sha256 "d9b7f4f66a1ba1f5e904c9af47520e70e7ddfd96327a90582cc87f07ca5240ad"

  url "https://github.com/crljnlabs/git-cowork/releases/download/v#{version}/git-cowork-#{version}-macos-arm64.dmg"
  name "git-cowork"
  desc "Git client with a task board and reviews stored in the repository"
  homepage "https://github.com/crljnlabs/git-cowork"

  # Apple silicon only: there is no Intel build. macOS 14: build-mac-app.sh's
  # LSMinimumSystemVersion.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "git-cowork.app"

  zap trash: "~/Library/Application Support/git-cowork"
end
