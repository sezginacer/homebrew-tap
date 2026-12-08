# sezginacer/homebrew-tap

Homebrew tap for:

- [Claude Watcher](https://github.com/sezginacer/claude-watcher), a macOS menu bar app that shows your Claude usage limits.

  ```bash
  brew install sezginacer/tap/claude-watcher
  ```

- [chokepoint](https://github.com/sezginacer/chokepoint), a simulated external service for load testing what your app does when a dependency becomes the bottleneck. macOS and Linux.

  ```bash
  brew install sezginacer/tap/chokepoint
  chokepoint config.yaml
  ```

  To try it with the example config:

  ```bash
  chokepoint "$(brew --prefix)/share/chokepoint/config.yaml"
  ```

Upgrade with `brew upgrade <name>`, remove with `brew uninstall <name>`.
