cask "wireveil" do
  version "1.0.5"
  sha256 "24fb9f59cf05fa93673e3f43a2d583b50c484a30f578b0cd478ecccffa990fd6"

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
