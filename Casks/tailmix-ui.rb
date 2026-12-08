cask "tailmix-ui" do
  version "0.3.0"
  sha256 "6d199f43db6425cc0330bb872bb64e7f578574d91972d674048343572ac0e5ea"

  url "https://github.com/gusfune/tailmix-ui/releases/download/v#{version}/Tailmix-#{version}.dmg"
  name "Tailmix UI"
  desc "Menu bar app for tailmix"
  homepage "https://github.com/gusfune/tailmix-ui"

  livecheck do
    url "https://github.com/gusfune/tailmix-ui/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Tailmix.app"

  uninstall quit: "com.duckrubberduck.tailmixui"

  zap trash: [
    "~/Library/Caches/com.duckrubberduck.tailmixui",
    "~/Library/Preferences/com.duckrubberduck.tailmixui.plist",
  ]
end
