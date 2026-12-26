cask "wireveil" do
  version "1.0.1"
  sha256 "9e3795d0d2b751e81ac9f69a51895696c1691b8c2cfb4435d1a7d86334cac984"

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
