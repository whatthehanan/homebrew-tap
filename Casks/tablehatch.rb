cask "tablehatch" do
  version "0.7.0"
  sha256 "91a181df843f4248d9d8cfcfc84448e54de8cb1ffcf960a015db5a948e66f355"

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
