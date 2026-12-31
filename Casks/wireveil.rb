cask "wireveil" do
  version "1.0.5"
  sha256 "9f21b78f12d12eef657c333ce3ce7cfd697282fd07f6d68b6758f8feacfa61e7"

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
