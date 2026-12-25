cask "caffeine-modes" do
  version "1.2.3"
  sha256 "086fe0917b8c1d6eeb8d5caf53695408075a788dd77d4bd0a3270fed35056bec"

  url "https://github.com/andreasnlarsen/caffeine-modes/releases/download/v#{version}/Caffeine-Modes-#{version}.dmg"
  name "Caffeine Modes"
  desc "Keep your Mac awake with Work, Night and Travel modes"
  homepage "https://github.com/andreasnlarsen/caffeine-modes"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Caffeine Modes.app"

  uninstall quit: "com.andreaslar.caffeinemodes"

  zap trash: "~/Library/Preferences/com.andreaslar.caffeinemodes.plist"

  caveats <<~EOS
    Work uses macOS directly. For protected Night and Travel, use
    Amphetamine 5.3.2 from the Mac App Store and its matching Power Protect
    helper if Setup requests it.
      https://apps.apple.com/app/amphetamine/id937984704
    Open Amphetamine once, then open Caffeine Modes and follow Settings > Setup.

    Turn the mode Off before you remove Caffeine Modes. Removing the app does
    not end an Amphetamine session.
  EOS
end
