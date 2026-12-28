cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.14"
  sha256 arm:   "7d6d3a2bd1deae04b7ea0a93f28de444016d75c0139d18495080c38c078e9f35",
         intel: "c3ee141ef527d6b42446e7e848533f2d10474e472c82228ba0cad6672166c4f5"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
