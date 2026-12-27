cask "multica-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.17.4"
  sha256 arm:   "9bb3786dd28c008ae78038055e4e45e33eb39fa2f0f9e962d258eca59e16ebcb",
         intel: "7d1e29588c04d58104e970cf6c964f9137af12db644c52a2dd9e275743c7822f"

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
