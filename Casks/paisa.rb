cask "paisa" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.1"
  sha256 arm:   "0c3fb2fad86e7c610950d4207c67d3f3c0151b57b6b8fd771a7bdb4e103241cc",
         intel: "552a9d3c0347012673c431e30a4e4523d9c568a37ca57c956910845c97f95c09"

  url "https://github.com/ananthakumaran/paisa/releases/download/v#{version}/paisa-app-macos-#{arch}.dmg"
  name "Paisa"
  desc "Personal finance manager"
  homepage "https://paisa.fyi/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Paisa.app"

  zap trash: [
    "~/Library/Caches/fyi.paisa.Paisa",
    "~/Library/Preferences/fyi.paisa.Paisa.plist",
  ]
end
