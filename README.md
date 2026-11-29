# plenarius/tap

Homebrew casks for plenarius's programs.

## NWN Landscaper

[NWN Landscaper](https://landscaper.layonara.com/) for Apple silicon and Intel Macs:

```sh
brew install --cask plenarius/tap/nwn-landscaper
```

- **Update:** the app updates itself, from 0.7.4 on. One from 0.7.3 or before: `brew upgrade --cask nwn-landscaper`, once.
- **Remove:** `brew uninstall --cask nwn-landscaper`. Your areas stay in `~/.local/share/landscaper`; `brew uninstall --zap --cask nwn-landscaper` removes them too.

The cask follows [the releases](https://github.com/plenarius/nwn-landscaper/releases): publishing one updates
`Casks/nwn-landscaper.rb` (`.github/workflows/packages.yml` in nwn-landscaper).
