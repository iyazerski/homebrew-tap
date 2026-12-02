# Homebrew tap

Mac apps and command-line tools by [Ihar Yazerski](https://github.com/iyazerski), packaged for [Homebrew](https://brew.sh).

## Install

```sh
brew install --cask iyazerski/tap/fettle
brew install --cask iyazerski/tap/piron
brew install --cask iyazerski/tap/clipsync
brew install iyazerski/tap/lspyx
```

To install by the short name, add and trust the tap once. Homebrew loads casks from other taps only once you trust them:

```sh
brew tap iyazerski/tap
brew trust iyazerski/tap
brew install --cask fettle
brew install --cask piron
brew install --cask clipsync
brew install lspyx
```

## Apps and tools

| Name | Install | What it does |
| --- | --- | --- |
| [Fettle](https://github.com/iyazerski/fettle) | `brew install --cask iyazerski/tap/fettle` | Fix grammar and translate selected text in any Mac app with one shortcut. |
| [Piron](https://github.com/iyazerski/piron) | `brew install --cask iyazerski/tap/piron` | Tiny and fast native Rust app for coding agents on Apple Metal, powered by pi. |
| [lspyx](https://github.com/iyazerski/lspyx) | `brew install iyazerski/tap/lspyx` | Python code navigation and diagnostics for AI coding agents, as an MCP server and CLI. Runs on macOS and Linux. |
| [clipsync](https://github.com/iyazerski/clipsync) | `brew install --cask iyazerski/tap/clipsync` | Copy on one device, paste on another. Sync your clipboard across Mac, Windows, and Android. |

## Unsigned apps

These apps aren't notarized by Apple, so macOS blocks each one the first time you open it. To allow it, open the app once, then go to **System Settings > Privacy & Security** and click **Open Anyway**. macOS asks only once per app.

## Updates

Each project's release pipeline updates its cask or formula here. Apps that update themselves, like Fettle, Piron, and clipsync, are marked `auto_updates`, so `brew upgrade` leaves them alone unless you add `--greedy`.
