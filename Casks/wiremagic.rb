cask "wiremagic" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "342f39a0ddcd034601aafb84ddc96134a36dd343274d2e4f9f038c36c3e92ef9",
         intel: "1a3b5633880b0342df94f031b1f27867f0bb862aa27f4fa6fd7aa6770525a031"

  url "https://updates.wiremagic.app/stable/mac/#{arch}/WireMagic-#{version}-mac-#{arch}.dmg",
      verified: "updates.wiremagic.app/stable/mac/"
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
