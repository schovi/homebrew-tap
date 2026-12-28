cask "amcp" do
  version "0.2.1"
  sha256 "7b0e350963b18c8d42ce524194706b4bd258f66992e81f6c557e8014a1e7ffe3"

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
