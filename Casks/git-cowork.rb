cask "git-cowork" do
  version "0.1.11"
  sha256 "319507c21bfa3af738da444b622a7caa0f4780d73ca17fd33a9b67c4edd2ebcd"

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
