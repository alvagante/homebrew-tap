cask "smack" do
  version "1.4.0"
  sha256 "e9173d65ec9d6ccdc364d99dfe094f9cd64c667d581dc34b5eaafbecadbee7d6"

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
