cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.4-beta"
  sha256 arm:   "687bb92e14c54b9de67d35374b11d6f4af9fb680684d2b9efae1cd38511e0df8",
         intel: "9df08355b6ede31bb0bbd1cdccc5c983b46965bb51d95aba35c6780a06de9db7"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.4_#{arch}.dmg"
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
