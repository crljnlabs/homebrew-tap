cask "git-cowork-linux" do
  version "0.1.1"
  sha256 "dfab3f11c7856032a1fd113960365d5fa9f11a3b6be17a965595b89ef8acbb14"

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
