# wfnuser/homebrew-tap

Homebrew tap for [CoWiki](https://github.com/wfnuser/cowiki).

## Install CoWiki Desktop (macOS)

```bash
brew tap wfnuser/tap
brew trust wfnuser/tap # required on Homebrew 7+ for third-party taps
brew install --cask wfnuser/tap/cowiki
```

Supports both Apple Silicon (`arm64`) and Intel (`x86_64`) Macs automatically.

## Upgrade

```bash
brew upgrade --cask wfnuser/tap/cowiki
```

## Note on macOS Gatekeeper

CoWiki Desktop builds are currently unsigned and unnotarized. If macOS Gatekeeper blocks the first launch, approve it via **System Settings → Privacy & Security → Open Anyway**, or run:

```bash
xattr -dr com.apple.quarantine "/Applications/CoWiki.app"
```
