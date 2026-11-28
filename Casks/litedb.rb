cask "litedb" do
  arch arm: "aarch64", intel: "x64"

  version "2.7.0"
  sha256 arm: "e93af28bdf5c9c707a6799f65852b03364534a13cc05350399b315580ddcdde3", intel: "e84dddbb1499be70b3b8fc3e0dddb3080ed063b72f412b34904c6b9c800aab42"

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
