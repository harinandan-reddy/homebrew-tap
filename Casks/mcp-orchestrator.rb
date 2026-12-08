cask "mcp-orchestrator" do
  version "0.2.2"
  sha256 "68e458621fc05f801c007cc3fdc47cc4b80affc3018168e9d9a4cbfd814e840d"

  url "https://f005.backblazeb2.com/file/mcp-orchestrator/releases/MCPOrchestrator-#{version}.dmg"
  name "MCP Orchestrator"
  desc "Manage MCP servers and agent skills from one place"
  homepage "https://mcporchestrator.app/"

  livecheck do
    url "https://mcporchestrator.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "MCPOrchestrator.app"

  uninstall launchctl: "net.bedar.MCPOrchestratorMenuBarApp",
            quit:      [
              "net.bedar.MCPOrchestrator",
              "net.bedar.MCPOrchestratorMenuBarApp",
            ]

  zap trash: [
    "~/Library/Application Support/MCPOrchestrator",
    "~/Library/Caches/net.bedar.MCPOrchestrator",
    "~/Library/HTTPStorages/net.bedar.MCPOrchestrator",
    "~/Library/LaunchAgents/net.bedar.MCPOrchestratorMenuBarApp.plist",
    "~/Library/Preferences/net.bedar.MCPOrchestrator.plist",
    "~/Library/Preferences/net.bedar.MCPOrchestratorMenuBarApp.plist",
  ]
end
