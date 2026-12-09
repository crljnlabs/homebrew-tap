# crljn.labs Homebrew tap

Mac apps by crljn.labs, signed with a Developer ID and notarized by Apple. Apple silicon only.

```bash
brew trust crljnlabs/tap   # once: Homebrew loads casks of non-official taps only when trusted
brew install --cask crljnlabs/tap/anydeck
brew install --cask crljnlabs/tap/actlete
brew install --cask crljnlabs/tap/actlete-admin
brew install --cask crljnlabs/tap/git-cowork-linux
```

Updates come with `brew upgrade`. `brew uninstall --zap --cask <name>` also removes the app's data.

| Cask | App |
| --- | --- |
| `anydeck` | Anydeck: map signals from custom input devices to actions on your computer |
| `actlete` | actlete: plan and log strength and endurance training |
| `actlete-admin` | actlete Admin: manage a self-hosted actlete backup server over SSH |
| `git-cowork-linux` | git-cowork-linux: git client with a task board and reviews stored in the repository |

## How releases get here

Each app's `scripts/build.py --release` builds and notarizes the app, uploads the `.dmg` as a
release of this repository (tags `anydeck-v…`, `desktop-v…`, `admin-v…`) and updates
`Casks/<name>.rb`. git-cowork-linux's `scripts/release.sh` puts its `.dmg` on the release of
its own repository (`crljnlabs/git-cowork-linux`, tag `v…`) and updates
`Casks/git-cowork-linux.rb`. Nothing here is edited by hand.
