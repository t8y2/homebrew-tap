cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.26"
  sha256 arm:   "845752862a3e360573e4b7629dd5e227dc32545d80cef0a0c8a3052e5d4f0058",
         intel: "6c5a3f4d7d8ae931e46dd690142a98e5d782cbb6ba4a898767e36217f9d18687"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
