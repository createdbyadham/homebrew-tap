cask "litedb" do
  arch arm: "aarch64", intel: "x64"

  version "2.13.1"
  sha256 arm: "c62bf8cfd14291e235754eafa163565eab8294d5e4f570721c1672810f08680c", intel: "9e53db20c310c111fbecedc31d5447046f1a3b8b217ab4bfb27a28456bc113ca"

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
