# frozen_string_literal: true

# MCP Dock - https://mcp.folay.top
cask "mcp-dock" do
  arch arm: "-arm64", intel: ""

  version "1.5.0"
  sha256 arm:   "135742d3d3e677ea1f1d6c760a6f678b9d0f26531fd59fce6639866f6e4cd2b9",
         intel: "87533c94ce5f06953f035c032dc8859c9c88672fdd3b55489cb24b0668acf428"

  url "https://github.com/folay-git/mcp-dock/releases/download/v#{version}/MCP.Dock-#{version}#{arch}.dmg"
  name "MCP Dock"
  desc "Manage MCP servers, Skills and Rules for AI coding clients"
  homepage "https://mcp.folay.top"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "MCP Dock.app"

  uninstall quit: "com.mcp-dock.app"

  zap trash: [
    "~/.mcp-dock",
    "~/Library/Application Support/mcp-dock",
    "~/Library/Caches/com.mcp-dock.app",
    "~/Library/Preferences/com.mcp-dock.app.plist",
    "~/Library/Saved Application State/com.mcp-dock.app.savedState",
    "~/Library/Logs/mcp-dock",
  ]
end
