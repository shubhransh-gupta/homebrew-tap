# Homebrew Tap for Shubhransh Gupta's Apps

Official Homebrew tap for [ShubhranshProxy](https://shubhransh-proxy.vercel.app), [AuraDesk Pro](https://github.com/shubhransh-gupta/AuraDesk), [MirrorLock](https://github.com/shubhransh-gupta/mirrorLock), and [pr-forge](https://github.com/shubhransh-gupta/pr-forge).

## Install ShubhranshProxy

Install via Homebrew:

```bash
brew install --cask shubhransh-gupta/tap/shubhransh-proxy
```

Or tap once and install:

```bash
brew tap shubhransh-gupta/tap
brew install --cask shubhransh-proxy
```

ShubhranshProxy installs directly into `/Applications` with quarantine flags cleared. Website & DMG downloads: [shubhransh-proxy.vercel.app](https://shubhransh-proxy.vercel.app).

## Install AuraDesk Pro

Install via Homebrew:

```bash
brew install --cask shubhransh-gupta/tap/auradesk
```

Or tap once and install:

```bash
brew tap shubhransh-gupta/tap
brew install --cask auradesk
```

AuraDesk installs directly into `/Applications` with quarantine flags cleared.

## Install MirrorLock

Install with Homebrew:

```bash
brew install --cask shubhransh-gupta/tap/mirrorlock
```

## Install pr-forge (CLI)

```bash
brew install shubhransh-gupta/tap/pr-forge
```

## Updating

```bash
brew upgrade --cask shubhransh-proxy
# or for other apps / tools:
brew upgrade --cask auradesk mirrorlock
brew upgrade pr-forge
```

## Uninstalling

```bash
brew uninstall --cask shubhransh-proxy
# or:
brew uninstall --cask auradesk mirrorlock
brew uninstall pr-forge
```

## Casks in this Tap

| Cask | Version | Description |
|---|---|---|
| [`shubhransh-proxy`](Casks/shubhransh-proxy.rb) | `3.10.0` | Native macOS HTTP(S) debugging proxy & Charles/Proxyman alternative ([website](https://shubhransh-proxy.vercel.app) · [repo](https://github.com/shubhransh-gupta/ShubhranshProxy)) |
| [`auradesk`](Casks/auradesk.rb) | — | 4K live motion desktop, screen saver & lock screen engine for macOS (< 0.2% CPU) |
| [`mirrorlock`](Casks/mirrorlock.rb) | — | Lock keyboard & mouse behind a live desktop mirror for AI botsitting |

## Formulas in this Tap

| Formula | Version | Description |
|---|---|---|
| [`pr-forge`](Formula/pr-forge.rb) | `1.0.0` | Token-efficient PR-to-Production agent with Xcode 27 iOS & Zero-Bloat Swift skills |
