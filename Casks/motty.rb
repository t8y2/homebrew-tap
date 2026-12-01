cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.49"
  sha256 arm:   "a37275090f96a36f64fe499109f5b3373d8f870a99b89319f8d795458c2e8fd3",
         intel: "d509d39975f8bce6f5074325ccf76cfca39eb62fc4cd9d8f0428384d65d6e5fb"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
