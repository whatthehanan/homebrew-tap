cask "tablehatch" do
  version "0.5.1"
  sha256 "cc8cd145b67b4ef54394f36a215d6f803591c8488725a12a2e6855883cde781e"

  url "https://github.com/whatthehanan/tablehatch/releases/download/v#{version}/TableHatch-#{version}-macos-arm64.zip"
  name "TableHatch"
  desc "Database client for SQLite, MySQL, MariaDB and PostgreSQL"
  homepage "https://github.com/whatthehanan/tablehatch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "TableHatch.app"

  # The app was called Vein until 0.4.0, and reads that folder if it is there.
  zap trash: [
    "~/Library/Application Support/TableHatch",
    "~/Library/Application Support/Vein",
  ]

  caveats <<~EOS
    TableHatch isn't notarized by Apple, so macOS blocks it the first time.
    Try to open it once, then go to System Settings > Privacy & Security
    and choose Open Anyway.
  EOS
end
