cask "litedb" do
  arch arm: "aarch64", intel: "x64"

  version "2.15.1"
  sha256 arm: "ff9cc34f4c4e6770069a30d3b6ff87c133d9afc6e353e5d52701d621f54f573e", intel: "d177f7e16a4555bbd77c827e3743d50e4534817ea42000a8fb9bce15d317a08c"

  url "https://github.com/createdbyadham/LiteDB/releases/download/v#{version}/LiteDB_#{version}_#{arch}.dmg"
  name "LiteDB"
  desc "SQLite, PostgreSQL and MySQL client where AI agents' writes wait for approval"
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
    "~/Library/Logs/com.adhamehab.litedb",
    "~/Library/Preferences/com.adhamehab.litedb.plist",
    "~/Library/Saved Application State/com.adhamehab.litedb.savedState",
    "~/Library/WebKit/com.adhamehab.litedb",
  ]
end
