# Homebrew Cask for SoloDisplay.
#
# This file belongs in your tap repo (fanckush/homebrew-solodisplay) at
# Casks/solodisplay.rb, not in the main app repo. It is kept here as the source of
# truth. The Release workflow bumps the copy in the tap.
cask "solodisplay" do
  version "0.11.3"
  sha256 "87518b1ef4a53889ff91d7914f0e7d98247155677894d98952212b664831c01e"

  url "https://github.com/fanckush/SoloDisplay/releases/download/v#{version}/SoloDisplay-#{version}.zip"
  name "SoloDisplay"
  desc "Turns off the MacBook internal display when docked to an external monitor"
  homepage "https://github.com/fanckush/SoloDisplay"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself through Sparkle, so brew leaves upgrades to it.
  auto_updates true
  depends_on macos: :sequoia

  app "SoloDisplay.app"

  zap trash: [
    "~/Library/Application Support/SoloDisplay",
    "~/Library/Preferences/dev.solodisplay.SoloDisplay.plist",
  ]
end
