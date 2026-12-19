cask "nwn-landscaper" do
  version "0.26.0"
  sha256 "55f35109ef15d0e9040990f33935d11458717407dcac6c3c713720391fe3d1c9"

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
