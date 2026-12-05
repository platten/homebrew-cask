# homebrew-cask

Homebrew Cask tap for [TOM](https://github.com/platten/tom), the local-first
1:1 meeting recorder.

```sh
brew trust platten/cask          # once; Homebrew 7 gates third-party taps
brew install --cask platten/cask/tom
```

`Casks/tom.rb` is regenerated and pushed by the release workflow of the main
repository (`.github/workflows/release.yml`, `update-tap` job) whenever a
`v*` tag ships — do not edit it by hand.
