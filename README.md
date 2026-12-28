# Homebrew tap

Install [TableHatch](https://github.com/whatthehanan/tablehatch), a small, native database client for the Mac:

```bash
brew install --cask whatthehanan/tap/tablehatch
```

It needs macOS 15 or later on Apple silicon. TableHatch isn't notarized by Apple, so macOS blocks it the first time. Try to open it once, then go to System Settings → Privacy & Security and choose **Open Anyway**.

TableHatch was called Vein until 0.4.0. If you installed `vein`, quit it and run `brew update && brew upgrade --cask whatthehanan/tap/tablehatch`. Your connections and passwords are kept.

## Update for a new release

In `Casks/tablehatch.rb`, change `version` and set `sha256` to the output of:

```bash
shasum -a 256 TableHatch-X.Y.Z-macos-arm64.zip
```
