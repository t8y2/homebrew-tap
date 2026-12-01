cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.50"
  sha256 arm:   "43de40fa43d0ff5c77f6ce0fc14680c2dc480065bda47ee5ebb9e3fccb545cf4",
         intel: "6a379cac4026902197b15eab7679a23deaa7538f242060279d1321eaaf5bf47f"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
