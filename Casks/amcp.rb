cask "amcp" do
  version "0.1.0"
  sha256 "3d9baa91d175c651ddc15fad15bb2d684119503c0374d80ba2297a1d47d9f650"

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
