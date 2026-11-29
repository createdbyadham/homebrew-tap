cask "litedb" do
  arch arm: "aarch64", intel: "x64"

  version "2.8.0"
  sha256 arm: "0672f97cbde35e34f6e2c432a0ad583dbb321b205fa0a48b9b405334ba85abe0", intel: "ce248e3a53aebb253b2d2eb584f6e29fe1873f2495506c416312dead173f2e09"

  url "https://github.com/createdbyadham/LiteDB/releases/download/v#{version}/LiteDB_#{version}_#{arch}.dmg"
  name "LiteDB"
  desc "SQLite and PostgreSQL desktop client"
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
