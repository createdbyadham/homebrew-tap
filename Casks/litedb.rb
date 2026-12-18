cask "litedb" do
  arch arm: "aarch64", intel: "x64"

  version "2.11.2"
  sha256 arm: "4b36c11b3d08ac794c6f07e698bf65fe2cddd9942bafaf4b36b86ba7317701a4", intel: "f627c1550edc8a3ed046578bd961ca5fcf0349b850e601cc13f6a41deedcb893"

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
