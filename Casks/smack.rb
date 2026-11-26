cask "smack" do
  version "1.3.0"
  sha256 "4c897623a63ea08282ed2c02a9172c20221e78ff8b67974225a4b854f8b938ec"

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
