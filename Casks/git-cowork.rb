cask "git-cowork" do
  version "0.1.5"
  sha256 "be95bcda3becec6c1635171a9702a689b97ab9dfcfa0b0be0ef0d5561ad07966"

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
