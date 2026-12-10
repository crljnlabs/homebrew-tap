cask "git-cowork-linux" do
  version "0.1.4"
  sha256 "aeb55888de41e4a1baf32c69ec1781a3611c3425c6f85f2a3af1af759f28bc90"

  url "https://github.com/crljnlabs/git-cowork/releases/download/v#{version}/git-cowork-linux-#{version}-macos-arm64.dmg"
  name "git-cowork-linux"
  desc "Git client with a task board and reviews stored in the repository"
  homepage "https://github.com/crljnlabs/git-cowork"

  # Apple silicon only: there is no Intel build. macOS 14: build-mac-app.sh's
  # LSMinimumSystemVersion.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "git-cowork-linux.app"

  zap trash: "~/Library/Application Support/git-cowork"
end
