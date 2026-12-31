cask "git-cowork" do
  version "0.1.15"
  sha256 "2f0df263c977e5786ccc8cf8e74fab9578bfb0f90a93a95bfaa9ab7b8d06f830"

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
