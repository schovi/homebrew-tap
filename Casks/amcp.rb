cask "amcp" do
  version "0.2.0"
  sha256 "336bc077a49cc3660705dd229746d559004c557db7b302ea4c4bb5bf4e29baff"

  url "https://github.com/schovi/amcp/releases/download/v#{version}/AMCP-#{version}.zip"
  name "AMCP"
  desc "Local MCP server for Reminders, Calendar, Notes, Messages and Contacts"
  homepage "https://github.com/schovi/amcp"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AMCP.app"

  zap trash: [
    "~/Library/Application Support/amcp",
    "~/Library/Preferences/cz.schovi.amcp.plist",
  ]

  caveats <<~EOS
    Open AMCP from Applications to choose the apps and grant access.
  EOS
end
