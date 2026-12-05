# homebrew-cask

Homebrew Cask tap for [TOM](https://github.com/platten/tom), the local-first
1:1 meeting recorder.

```sh
brew install --cask platten/tom
```

`Casks/tom.rb` is regenerated and pushed by the release workflow of the main
repository (`.github/workflows/release.yml`, `update-tap` job) whenever a
`v*` tag ships — do not edit it by hand.
