cask "smack" do
  version "1.2.0"
  sha256 "ef2b81971c0cb0c152a7e680022b643f6f07fe01c92de419b5e7586ca483811b"

  url "https://github.com/alvagante/smack/releases/download/v#{version}/Smack-v#{version}-macOS-arm64.zip"
  name "Smack"
  desc "Live system monitor in the notch and menu bar"
  homepage "https://github.com/alvagante/smack"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Smack.app"
  binary "#{appdir}/Smack.app/Contents/Helpers/smack"

  zap trash: [
    "~/Library/Application Support/Smack",
    "~/Library/Preferences/it.lab42.smack.plist",
  ]
end
