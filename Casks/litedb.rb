cask "litedb" do
  arch arm: "aarch64", intel: "x64"

  version "2.9.0"
  sha256 arm: "8192cc7709887bd98e35edf67d69e8bf5a8b9c3d4d2709f8c5b7e7a018f86185", intel: "e4690d5d4e0af398ac1e982a9bc5468ce43e3afd5c61214e3bce1cac55676c05"

  url "https://github.com/createdbyadham/LiteDB/releases/download/v#{version}/LiteDB_#{version}_#{arch}.dmg"
  name "LiteDB"
  desc "SQLite, PostgreSQL and MySQL desktop client"
  homepage "https://github.com/createdbyadham/LiteDB"

  livecheck do
    url "https://github.com/createdbyadham/LiteDB/releases/latest"
    regex(%r{/tag/(?:app-)?v?(\d+(?:\.\d+)+)}i)
  end

  auto_updates true

  app "LiteDB.app"

  zap trash: [
    "~/Library/Application Support/com.adhamehab.litedb",
    "~/Library/Caches/com.adhamehab.litedb",
    "~/Library/Logs/LiteDB",
    "~/Library/Preferences/com.adhamehab.litedb.plist",
    "~/Library/Saved Application State/com.adhamehab.litedb.savedState",
  ]
end
