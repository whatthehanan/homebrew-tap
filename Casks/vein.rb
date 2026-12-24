cask "vein" do
  version "0.3.2"
  sha256 "9cec462cf4ea5d372a2d4791ff66e543088b361a9fdfa6b4df2cf3c39fea6ea2"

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
