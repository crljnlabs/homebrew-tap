# crljn.labs Homebrew tap

Mac apps by crljn.labs, signed with a Developer ID and notarized by Apple. Apple silicon only.

```bash
brew install --cask --force crljnlabs/tap/anydeck
brew install --cask --force crljnlabs/tap/actlete
brew install --cask --force crljnlabs/tap/actlete-admin
brew install --cask --force crljnlabs/tap/git-cowork-linux
```

The same line updates. With the tap's name in it Homebrew looks at the tap first, while a plain
`brew upgrade` looks only about once a day. `--force` replaces an app that was installed another way.
`brew uninstall --zap --cask <name>` also removes the app's data.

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
