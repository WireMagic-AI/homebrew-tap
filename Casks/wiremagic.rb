cask "wiremagic" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "c21b6e18bcc10b62ff597ec204c177ab39b5922ede126bffcebfd8bf88183ba9",
         intel: "67395ce2971857a1fd2235567140a59723ca355287213787e0324e1b38b75122"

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
