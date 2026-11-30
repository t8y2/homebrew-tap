cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.45"
  sha256 arm:   "d197b1da8e4f0a8137f11af4daac662119b1ecfd3bd7e86bcbbdeb6667213a5c",
         intel: "9b9b66f6444a3847e4abd675cc9b1897127113ab598b6dc2b29de67f1bc8e2f7"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
