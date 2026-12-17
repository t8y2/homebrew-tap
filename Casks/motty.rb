cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.87"
  sha256 arm:   "4039bd6968b593ef7fa87496998717948b37bd6c559908554e36dff2679c093c",
         intel: "2a744bfa46cb35459d189e5985d3054a00f5d0281388ffda12d6d4f9b2bbc8e2"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
