cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.48"
  sha256 arm:   "f60a56c3f8b422ed3ac15eac9deb896a556c3506178aac1709a21bb9d8917eaa",
         intel: "8aaa3c1de51f2a25d686b79fa4afbd08f2f99ace652259e134f4c0eb978bf2da"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
