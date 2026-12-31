cask "wireveil" do
  version "1.0.4"
  sha256 "0acf438a1662a8987daf791b707bc3a6524588b3da9bfd4a7ce1d5c9f0e925c9"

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
