cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.13"
  sha256 arm:   "36723e5691ab2a1d4467c614b5e1f741a727f07c00ad3d97463f2aea7d371090",
         intel: "e9d460cda52849503c0d379abdd7fd8a366faa11364c718d1c0ee9c357b8ba64"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH client with terminal, SFTP, port forwarding and an AI assistant"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
