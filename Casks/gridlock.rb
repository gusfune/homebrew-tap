# Cask template for the personal tap. `scripts/release.sh` writes a copy with the version and the
# SHA-256 filled in to .build/release/gridlock.rb. Copy that file to Casks/gridlock.rb in the tap.
cask "gridlock" do
  version "1.1.1"
  sha256 "baf690ea2b50887f5182870984b8574eb7070ba6df4348a46bb809ed4d6f1f4e"

  url "https://github.com/gusfune/gridlock/releases/download/v#{version}/Gridlock-#{version}.zip"
  name "Gridlock"
  desc "Tiling window manager with fixed grids, home cells, and tabbed cells"
  homepage "https://github.com/gusfune/gridlock"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Gridlock.app"

  uninstall quit: "com.duckrubberduck.gridlock"

  zap trash: [
    "~/.config/gridlock",
    "~/Library/Application Support/Gridlock",
    "~/Library/Logs/Gridlock",
    "~/Library/Preferences/com.duckrubberduck.gridlock.plist",
  ]
end
