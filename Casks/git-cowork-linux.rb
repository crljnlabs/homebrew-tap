cask "git-cowork-linux" do
  version "0.1.0"
  sha256 "ca9ab6ec6ef56e8bee6306ece468969c9fabb539f1ffe40289160f60384d915f"

  url "https://github.com/crljnlabs/git-cowork-linux/releases/download/v#{version}/git-cowork-linux-#{version}-macos-arm64.dmg"
  name "git-cowork-linux"
  desc "Git client with a task board and reviews stored in the repository"
  homepage "https://github.com/crljnlabs/git-cowork-linux"

  # Apple silicon only: there is no Intel build. macOS 14: build-mac-app.sh's
  # LSMinimumSystemVersion.
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "git-cowork-linux.app"

  zap trash: "~/Library/Application Support/git-cowork"
end
