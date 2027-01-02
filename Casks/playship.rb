cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.7-beta"
  sha256 arm:   "5dd60c68834803a53f3dc35fddc09ddcb5873f166a5bd693ffe43a5139fbd609",
         intel: "d3914c847c9b80d604e3b9cb50dd2eb4134feb533d8e4f7d0a4968d60487eebe"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.7_#{arch}.dmg"
  name "PlayShip"
  desc "Native Google Play Release Workbench for macOS"
  homepage "https://playship.kardlab.site"

  depends_on macos: ">= :monterey"

  app "PlayShip.app"

  zap trash: [
    "~/Library/Application Support/com.playship.desktop",
    "~/Library/Caches/com.playship.desktop",
    "~/Library/Preferences/com.playship.desktop.plist",
  ]

  caveats <<~EOS
    PlayShip public beta is not yet Apple-notarized.
    Before first launch, run once to clear macOS Gatekeeper quarantine:
      xattr -cr /Applications/PlayShip.app
  EOS
end
