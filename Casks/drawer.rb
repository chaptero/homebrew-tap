cask "drawer" do
  version "1.5"
  sha256 "98e82d55b19406a18c87797fdb43e3993dedeb037b7f63f0ed2cde2603f04997"

  url "https://github.com/chaptero/Drawer/releases/download/v1.5/Drawer.dmg"
  name "Drawer"
  desc "Tuck menu bar icons into a drawer behind a single chevron"
  homepage "https://github.com/chaptero/Drawer"

  # Drawer updates itself (Sparkle), so Homebrew leaves updating to it.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Drawer.app"

  uninstall quit: "app.drawer.Drawer"

  zap trash: [
    "~/Library/Application Support/Drawer",
    "~/Library/Caches/app.drawer.Drawer",
    "~/Library/HTTPStorages/app.drawer.Drawer",
    "~/Library/Preferences/app.drawer.Drawer.plist",
  ]
end
