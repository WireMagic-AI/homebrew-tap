cask "wiremagic" do
  arch arm: "arm64", intel: "x64"

  version "1.3.1"
  sha256 arm:   "4c3ef38648a9a03ec763458bcd2ade7a50e9e7e253672244f5eac9c06dfda266",
         intel: "316ec1a82a8ed014d2a7a35b9e5146f01787ee077b28f2ec45cec19080b3e45c"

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
