cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.83"
  sha256 arm:   "470003a11975ee912b915951accae223f7ea374014e2b877196041a3929185ee",
         intel: "500a0ba7879cacaa5467b1fe3b241253043ebefdac8eb3cad872475559650ab1"

  url "https://github.com/t8y2/dbx/releases/download/v0.6.83/DBX_#{version}_#{arch}.dmg"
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
