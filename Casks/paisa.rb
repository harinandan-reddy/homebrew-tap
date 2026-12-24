cask "paisa" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.2"
  sha256 arm:   "7571c82538ecff08bd3812b06a6978614545acde05de2798362d7a7f55d9043a",
         intel: "577018c2ec0266d6541c293fa1684653bb134095eb25ab16998e36189899a19d"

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
