cask "smack" do
  version "1.1.0"
  sha256 "74f757ae16f0582c324daf1f24a813c38e11a623843b87cd9f522fc1485d2ff8"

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
