cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.53"
  sha256 arm:   "dffe5da83ee4334fb02678348a038eaa23cc24da53bcef6f3b8f4846b74f59d9",
         intel: "48d61415d9e39d753b377b663ca25d986d6c1ef051bd8dcc13c8a7ee3939391e"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
