cask "wireveil" do
  version "1.0.5"
  sha256 "8dc2929d4ad6d6d1eaf7c644e7995a9f29ae56c609ae5f286196c64eb68fa108"

  url "https://github.com/fuatu/homebrew-wireveil/releases/download/v#{version}/Wireveil-#{version}.dmg"
  name "Wireveil"
  desc "Native macOS network monitor, kernel firewall, and encrypted DNS utility"
  homepage "https://wireveil.net"

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Wireveil.app"
  binary "#{appdir}/Wireveil.app/Contents/MacOS/wireveil"

  uninstall quit: "com.fuatulugay.wireveil"

  zap trash: [
    "~/Library/Application Support/Wireveil",
    "~/Library/Preferences/com.fuatulugay.wireveil.plist",
    "~/Library/Caches/com.fuatulugay.wireveil",
  ]
end
