cask "git-cowork-linux" do
  version "0.1.2"
  sha256 "5acfe918ca29f909a3c462b70a6e3b1d473fd6d7eec62bd72e73332f2273843e"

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
