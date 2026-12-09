cask "playship" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.0-beta"
  sha256 arm:   "47d9faee7c2510213a6c6f42c9f407af56e18e6b07305cb5e384e0defc4991ff",
         intel: "fae981c6fb1236e759dce3c6d81e723a475a9bca2a7a4196acd00107a6a61876"

  url "https://github.com/playship-app/playship/releases/download/v#{version}/PlayShip_0.8.0_#{arch}.dmg"
  name "PlayShip"
  desc "Native Google Play Release Workbench for macOS"
  homepage "https://github.com/playship-app/playship"

  depends_on macos: ">= :monterey"

  app "PlayShip.app"

  zap trash: [
    "~/Library/Application Support/com.playship.desktop",
    "~/Library/Caches/com.playship.desktop",
    "~/Library/Preferences/com.playship.desktop.plist",
  ]

  caveats <<~EOS
    PlayShip public beta is not yet Apple-notarized.
    Install with `--no-quarantine` to skip macOS Gatekeeper prompts:
      brew install --cask --no-quarantine playship-app/tap/playship
  EOS
end
