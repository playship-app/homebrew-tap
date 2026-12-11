cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.1-beta"
  sha256 arm:   "06c34e20f4ec6dfc796cb2f0cc61b255daa29512513c6f371646be1423213c43",
         intel: "8844ca59d76fe107bba46dcc5423272c15d2bddf7c086d6c144620727569af59"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.1_#{arch}.dmg"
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
