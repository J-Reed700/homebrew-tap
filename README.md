# Homebrew Tap for Corpus

Install [Corpus](https://github.com/J-Reed700/corpus) on macOS (Apple Silicon, macOS 13.3+):

```bash
brew tap j-reed700/tap
brew install --cask j-reed700/tap/corpus
```

If Homebrew prompts about trusting a third-party tap, run `brew trust j-reed700/tap` first.

To upgrade later:

```bash
brew upgrade --cask j-reed700/tap/corpus
```

Corpus used to be called Lattice. If you installed `lattice` from this tap, `brew update && brew upgrade` moves you to `corpus`. Release 19 still installs as `Lattice.app`; later releases install as `Corpus.app`. Your library stays where it is.
