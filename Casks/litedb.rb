cask "litedb" do
  arch arm: "aarch64", intel: "x64"

  version "2.13.2"
  sha256 arm: "3fbf5acfec358adccf412ecb403bb2b8d5b863f3bdeb6e8053110b70ddefbb14", intel: "3f55c659c0a3cea2326efd89e3ee72e6baa4e151445eab0af7ff539bf6a84b44"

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
