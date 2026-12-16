cask "nwn-landscaper" do
  version "0.20.1"
  sha256 "47894cc5b184c7f94dbb2926cd95b5dfa9a6180bad49766cd7c361c1b6589056"

  url "https://github.com/plenarius/nwn-landscaper/releases/download/v#{version}/nwn-landscaper-#{version}-macos-universal.dmg"
  name "NWN Landscaper"
  desc "Paint terrain into Neverwinter Nights areas with generated tilesets"
  homepage "https://landscaper.layonara.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "NWN Landscaper.app"

  zap trash: [
    "~/.local/share/landscaper",
    "~/Library/Caches/io.github.plenarius.nwnlandscaper",
    "~/Library/HTTPStorages/io.github.plenarius.nwnlandscaper",
    "~/Library/Preferences/io.github.plenarius.nwnlandscaper.plist",
    "~/Library/Saved Application State/io.github.plenarius.nwnlandscaper.savedState",
    "~/Library/WebKit/io.github.plenarius.nwnlandscaper",
  ]
end
