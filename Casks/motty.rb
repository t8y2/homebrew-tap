cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.68"
  sha256 arm:   "683b4bc1ae0ba7a56ed0a95bf9e97dfce0280b5527a9bd2e70f835bbcdc054ca",
         intel: "0c4d52a256b96b690f75e1b0558632aaca7ba451b9e3435a8fca4a1435de0112"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
