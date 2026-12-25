cask "vein" do
  version "0.4.0"
  sha256 "65576235e74ac946f17036268b7374b34742ea0df2f6882809ccdb76d490aec0"

  url "https://github.com/whatthehanan/vein/releases/download/v#{version}/Vein-#{version}-macos-arm64.zip"
  name "Vein"
  desc "Database client for SQLite, MySQL, MariaDB and PostgreSQL"
  homepage "https://github.com/whatthehanan/vein"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Vein.app"

  zap trash: "~/Library/Application Support/Vein"

  caveats <<~EOS
    Vein isn't notarized by Apple, so macOS blocks it the first time.
    Try to open it once, then go to System Settings > Privacy & Security
    and choose Open Anyway.
  EOS
end
