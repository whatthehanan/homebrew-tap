# Homebrew tap

Install [TableHatch](https://github.com/whatthehanan/tablehatch), a small, native database client for the Mac:

```bash
brew install --cask whatthehanan/tap/tablehatch
```

Install [Detour](https://github.com/whatthehanan/detour), a debugging proxy for HTTP and HTTPS requests:

```bash
brew install --cask whatthehanan/tap/detour
```

Both need macOS 15 or later on Apple silicon. They aren't notarized by Apple, so macOS blocks each one the first time. Try to open it once, then go to System Settings → Privacy & Security and choose **Open Anyway**.

TableHatch was called Vein until 0.4.0. If you installed `vein`, quit it and run `brew update && brew upgrade --cask whatthehanan/tap/tablehatch`. Your connections and passwords are kept.

## Update for a new release

In the app's file in `Casks`, change `version` and set `sha256` to the output of this command, run on the zip from the new release:

```bash
shasum -a 256 APP-X.Y.Z-macos-arm64.zip
```
