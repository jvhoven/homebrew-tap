# jvhoven/homebrew-tap

Homebrew packages for [C4 Studio](https://github.com/jvhoven/c4-studio), a desktop editor for C4 software architecture models.

```sh
brew install --cask jvhoven/tap/c4-studio   # the app
brew install jvhoven/tap/c4                 # the `c4` command line tool
```

Upgrade with `brew upgrade`. Both need an Apple silicon Mac with macOS 12 or later. Intel Macs aren't supported.

C4 Studio isn't notarized by Apple. The cask removes the download quarantine after installing, so the app opens normally.

## How this tap is updated

Don't edit `Casks/` and `Formula/` by hand. On every release, C4 Studio's release pipeline:

1. uploads the macOS downloads to a `c4-studio-v<version>` release in this repo, and
2. rewrites `Casks/c4-studio.rb` and `Formula/c4.rb` from the templates in C4 Studio's `packaging/homebrew/` folder, then pushes them here.
