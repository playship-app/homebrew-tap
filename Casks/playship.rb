cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.2-beta"
  sha256 arm:   "be83ee917aa2556bfa86fa5733aad0ad7b24d786458a8f0cca8607e8deef1332",
         intel: "a47442018ba623e74a13011df63c50b41643b24767d066105c89c6362458374c"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.2_#{arch}.dmg"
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
