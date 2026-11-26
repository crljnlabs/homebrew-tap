# crljn.labs Homebrew tap

Mac apps by crljn.labs, signed with a Developer ID and notarized by Apple. Apple silicon only.

```bash
brew install --cask crljnlabs/tap/anydeck
brew install --cask crljnlabs/tap/actlete
brew install --cask crljnlabs/tap/actlete-admin
```

Updates come with `brew upgrade`. `brew uninstall --zap --cask <name>` also removes the app's data.

| Cask | App |
| --- | --- |
| `anydeck` | Anydeck: map signals from custom input devices to actions on your computer |
| `actlete` | actlete: plan and log strength and endurance training |
| `actlete-admin` | actlete Admin: manage a self-hosted actlete backup server over SSH |

## How releases get here

Each app's `scripts/build.py --release` builds and notarizes the app, uploads the `.dmg` as a
release of this repository (tags `anydeck-v…`, `desktop-v…`, `admin-v…`) and updates
`Casks/<name>.rb`. Nothing here is edited by hand.
