# wfnuser/homebrew-tap

Homebrew tap for [CoWiki](https://github.com/wfnuser/cowiki).

## Install CoWiki Desktop (macOS)

```bash
brew install --cask --no-quarantine wfnuser/tap/cowiki
```

Supports both Apple Silicon (`arm64`) and Intel (`x86_64`) Macs automatically.

## Upgrade

```bash
brew upgrade --cask --no-quarantine wfnuser/tap/cowiki
```

## Note on macOS Gatekeeper

CoWiki Desktop builds are currently unsigned and unnotarized. Passing `--no-quarantine` skips the Gatekeeper quarantine attribute on install. If macOS still blocks the first launch, run:

```bash
xattr -dr com.apple.quarantine "/Applications/CoWiki.app"
```
