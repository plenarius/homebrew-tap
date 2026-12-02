cask "nwn-landscaper" do
  version "0.10.2"
  sha256 "a79812fbf10abcca98d9b3f754ab2b457b0ecafbbf1e898974b16edac162d055"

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
