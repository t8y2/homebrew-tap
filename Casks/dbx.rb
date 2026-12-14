cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.81"
  sha256 arm:   "776672bd934986cce76a518def27430cce2ddde72f632d2f7268e27e4d7723fb",
         intel: "4dd83b541be6b25943e24cfac2dfeeeb6dc175d9becc848d70949234a6e74250"

  url "https://github.com/t8y2/dbx/releases/download/v0.6.81/DBX_#{version}_#{arch}.dmg"
  name "DBX"
  desc "Database management tool"
  homepage "https://dbxio.com/"

  depends_on macos: :big_sur

  app "DBX.app"

  zap trash: [
    "~/Library/Application Support/com.dbx.app",
    "~/Library/Caches/com.dbx.app",
    "~/Library/Logs/com.dbx.app",
    "~/Library/Preferences/com.dbx.app.plist",
  ]
end
