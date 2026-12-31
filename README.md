# Homebrew Tap for Sourcework

Install [Sourcework](https://github.com/J-Reed700/sourcework) on macOS (Apple Silicon, macOS 13.3+):

```bash
brew tap j-reed700/tap
brew install --cask j-reed700/tap/sourcework
```

If Homebrew prompts about trusting a third-party tap, run `brew trust j-reed700/tap` first.

To upgrade later:

```bash
brew upgrade --cask j-reed700/tap/sourcework
```

Sourcework used to be called Lattice, and briefly Corpus. If you installed `lattice` or `corpus` from this tap, `brew update && brew upgrade` moves you to `sourcework`. Release 19 still installs as `Lattice.app`; later releases install as `Sourcework.app`. The first time you open a later release, it moves your library to folders with the new name.

Don't uninstall with `--zap` unless you want to delete your library, imported files and downloaded models too.
