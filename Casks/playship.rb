cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.5-beta"
  sha256 arm:   "a6734acb2fb1f12a628d08a4f72ff41f13f8873226004abe8eec05619f4b3735",
         intel: "8f33cd2d32311ff6e04e1eaff306125e0b9b82e4722b87628934840b77905152"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.5_#{arch}.dmg"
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
