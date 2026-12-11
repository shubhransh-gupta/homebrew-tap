# Homebrew Tap for Shubhransh Gupta's Apps

Official Homebrew tap for [ShubhranshProxy](https://shubhransh-proxy.vercel.app), [AuraDesk Pro](https://github.com/shubhransh-gupta/AuraDesk), and [MirrorLock](https://github.com/shubhransh-gupta/mirrorLock).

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

## Updating

```bash
brew upgrade --cask auradesk
```

## Uninstalling

```bash
brew uninstall --cask auradesk
```

## Casks in this Tap

| Cask | Description |
|---|---|
| [`auradesk`](Casks/auradesk.rb) | 4K live motion desktop, screen saver & lock screen engine for macOS (< 0.2% CPU) |
| [`mirrorlock`](Casks/mirrorlock.rb) | Lock keyboard & mouse behind a live desktop mirror for AI botsitting |
| [`shubhransh-proxy`](Casks/shubhransh-proxy.rb) | Native macOS HTTP(S) debugging proxy & Charles/Proxyman alternative ([website](https://shubhransh-proxy.vercel.app)) |
