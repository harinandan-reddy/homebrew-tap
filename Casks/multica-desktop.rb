cask "multica-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.17.0"
  sha256 arm:   "bfcdb3d613a41166ddf3fc31207b1cb4745939c29b2dee4fe917406fae11adff",
         intel: "7b73b13f0db53ad47d34058618580e52fe01c4488ca4d326d03e307c0600ec32"

  url "https://github.com/multica-ai/multica/releases/download/v#{version}/multica-desktop-#{version}-mac-#{arch}.zip"
  name "Multica"
  desc "Desktop app for managing AI agents as teammates"
  homepage "https://github.com/multica-ai/multica"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Multica.app"

  zap trash: [
    "~/Library/Application Support/Multica",
    "~/Library/Caches/ai.multica.desktop",
    "~/Library/Preferences/ai.multica.desktop.plist",
  ]
end
