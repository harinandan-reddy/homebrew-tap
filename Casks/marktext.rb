cask "marktext" do
  arch arm: "arm64", intel: "x64"

  version "0.24.0"
  sha256 arm:   "7bba1ada401bbac5be4aa46de8761d0995c986d51643d17ecfecbeaf8251cab3",
         intel: "a77d6966ca07c5bfa9ea591f6f183e78bc4d62321a43545ec7fd5a97830ed215"

  url "https://github.com/marktext/marktext/releases/download/v#{version}/marktext-mac-#{arch}-#{version}.zip"
  name "MarkText"
  desc "Markdown editor"
  homepage "https://github.com/marktext/marktext"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "MarkText.app"

  zap trash: [
    "~/Library/Application Support/marktext",
    "~/Library/Caches/com.github.marktext.marktext",
    "~/Library/Preferences/com.github.marktext.marktext.plist",
    "~/Library/Saved Application State/com.github.marktext.marktext.savedState",
  ]

  caveats <<~EOS
    MarkText is ad-hoc signed and not notarized. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine /Applications/MarkText.app
  EOS
end
