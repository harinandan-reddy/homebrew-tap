cask "appcontext" do
  version "1.10.8"
  sha256 "5277f72d0ad7d5ac4491e71e2ce96bc2cd3bce5534ac32c34497d4d2c77e11ab"

  url "https://github.com/appcontext-dev/AppContext-Releases/releases/download/v#{version}/AppContext-#{version}-universal.dmg"
  name "AppContext"
  desc "Gives AI coding assistants visual context and manages MCP servers"
  homepage "https://appcontext.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "AppContext.app"

  uninstall quit: "dev.appcontext.mcp"

  zap trash: [
    "~/Library/Application Support/AppContext",
    "~/Library/Caches/dev.appcontext.mcp",
    "~/Library/Caches/dev.appcontext.mcp.ShipIt",
    "~/Library/HTTPStorages/dev.appcontext.mcp",
    "~/Library/Logs/AppContext",
    "~/Library/Preferences/dev.appcontext.mcp.plist",
    "~/Library/Saved Application State/dev.appcontext.mcp.savedState",
  ]
end
