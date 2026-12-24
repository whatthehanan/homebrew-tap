# Homebrew tap

Install [Vein](https://github.com/whatthehanan/vein), a small, native database client for the Mac:

```bash
brew install --cask whatthehanan/tap/vein
```

It needs macOS 15 or later on Apple silicon. Vein isn't notarized by Apple, so macOS blocks it the first time. Try to open it once, then go to System Settings → Privacy & Security and choose **Open Anyway**.

## Update for a new release

In `Casks/vein.rb`, change `version` and set `sha256` to the output of:

```bash
shasum -a 256 Vein-X.Y.Z-macos-arm64.zip
```
