cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.3-beta"
  sha256 arm:   "f7bef6567ec1882c908ec83366bc3db9b8874e71f84cced41df877e0db33aa75",
         intel: "3ceaef19f90c973f74f5ad519abde87e77c4d64804df0ca2910040cc349ac889"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.3_#{arch}.dmg"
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
