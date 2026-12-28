cask "detour" do
  version "0.1.0"
  sha256 "95fb9873bade895ece48bc9af073001ea67d65bbaa5f9039ac7b629e597c6699"

  url "https://github.com/whatthehanan/detour/releases/download/v#{version}/Detour-#{version}-macos-arm64.zip"
  name "Detour"
  desc "Debugging proxy for HTTP and HTTPS requests"
  homepage "https://github.com/whatthehanan/detour"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Detour.app"
  binary "#{appdir}/Detour.app/Contents/MacOS/detour"

  uninstall quit: "io.github.whatthehanan.detour"

  zap trash: "~/.detour"

  caveats <<~EOS
    Detour isn't notarized by Apple, so macOS blocks it the first time.
    Try to open it once, then go to System Settings > Privacy & Security
    and choose Open Anyway.
  EOS
end
