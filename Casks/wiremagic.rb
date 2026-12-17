cask "wiremagic" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "1abfc9abccae4a4aa80f40c55ef027933de893fb97cb509d82ecdc8a79985cc1",
         intel: "9a4b03a6a5c6caed325c6fa9b00583fec813d25075e222e5f48fc91da5d65cac"

  url "https://updates.wiremagic.app/stable/mac/#{arch}/WireMagic-#{version}-mac-#{arch}.dmg"
  name "WireMagic"
  desc "Wireframe and diagram canvas that AI agents can draw on"
  homepage "https://wiremagic.ai/"

  livecheck do
    url "https://updates.wiremagic.app/stable/mac/#{arch}/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "WireMagic.app"

  zap trash: [
    "~/Library/Application Support/WireMagic",
    "~/Library/Caches/ai.wiremagic.desktop",
    "~/Library/Caches/ai.wiremagic.desktop.ShipIt",
    "~/Library/Logs/WireMagic",
    "~/Library/Preferences/ai.wiremagic.desktop.plist",
    "~/Library/Saved Application State/ai.wiremagic.desktop.savedState",
  ]
end
