# Markus Kreitzer’s Homebrew tap

## Wattline

[Wattline](https://github.com/markuskreitzer/wattline) shows live battery power, capacity and charger profiles in the macOS menu bar. Requires an Apple silicon MacBook on macOS 14 or later.

```sh
brew install --cask markuskreitzer/tap/wattline
open /Applications/Wattline.app
```

The cask installs the ad hoc signed [GitHub release](https://github.com/markuskreitzer/wattline/releases/latest). It has no Apple notarization. If macOS blocks the download, [build from source](https://github.com/markuskreitzer/wattline#from-source).

Quit the app before upgrading with `brew upgrade --cask wattline` or removing with `brew uninstall --cask wattline`.

## Maintain the cask

On macOS with the GitHub CLI, run `./scripts/update-wattline.sh` to use the latest published version or pass a release tag. The script verifies the published checksum, bundle signature, version, identifier and architecture. Review the diff before pushing. The GitHub Actions smoke test installs and uninstalls the cask in a temporary directory.
