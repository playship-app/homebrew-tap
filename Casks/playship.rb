cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.6-beta"
  sha256 arm:   "9ed02187884bccc86d50ffc92db6ca74fd929e6b759568b70207fccb5e6b1a3c",
         intel: "375394cb5061362b5da0f31e6a3097a7faca937429adb38198a64d7354577354"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.6_#{arch}.dmg"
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
