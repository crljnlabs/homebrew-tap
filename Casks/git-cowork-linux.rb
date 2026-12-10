cask "git-cowork-linux" do
  version "0.1.3"
  sha256 "9a704d67d0f8babceae94e2c2d6b3c57c95cc647e6c007c30eaafaaa768d45a2"

  url "https://github.com/crljnlabs/git-cowork-linux/releases/download/v#{version}/git-cowork-linux-#{version}-macos-arm64.dmg"
  name "git-cowork-linux"
  desc "Git client with a task board and reviews stored in the repository"
  homepage "https://github.com/crljnlabs/git-cowork-linux"

  # Apple silicon only: there is no Intel build. macOS 14: build-mac-app.sh's
  # LSMinimumSystemVersion.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "git-cowork-linux.app"

  zap trash: "~/Library/Application Support/git-cowork"
end
