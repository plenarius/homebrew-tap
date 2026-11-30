cask "nwn-landscaper" do
  version "0.8.4"
  sha256 "20139854a9d8042a5d24c3b7872da3199e9703d3b345c0186bab447352d4e870"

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
