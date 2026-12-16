cask "dbx" do
  arch arm: "arm64", intel: "x64"

  version "0.6.82"
  sha256 arm:   "6a2375075ac27d50df2d265d092a03e818d106b4093acef4d0e4ceb58d2cfc22",
         intel: "8e0c5d625110bd5123b5b68ee0094805abe26534c8327245fe7a91623bb63fa6"

  url "https://github.com/t8y2/dbx/releases/download/v0.6.82/DBX_#{version}_#{arch}.dmg"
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
