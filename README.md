# plenarius/tap

Homebrew casks for plenarius's programs.

## NWN Landscaper

[NWN Landscaper](https://landscaper.layonara.com/) for Apple silicon and Intel Macs:

```sh
brew trust --cask plenarius/tap/nwn-landscaper
brew install --cask plenarius/tap/nwn-landscaper
```

Homebrew loads a cask from a tap outside its own only once you trust it, hence the first line.

- **Update:** `brew upgrade --cask nwn-landscaper`.
- **Remove:** `brew uninstall --cask nwn-landscaper`. Your areas stay in `~/.local/share/landscaper`; `brew uninstall --zap --cask nwn-landscaper` removes them too.

The cask follows [the releases](https://github.com/plenarius/nwn-landscaper/releases): publishing one updates
`Casks/nwn-landscaper.rb` (`.github/workflows/packages.yml` in nwn-landscaper).
