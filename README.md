# Capillary for Homebrew

Install the [Capillary SDK](https://github.com/dgtlss/capillary-sdk) on Apple Silicon with Homebrew.

```sh
brew install dgtlss/tap/capillary
capillary --version
capillary new --interactive
```

Install [Blood and the macOS build tools](https://usecapillary.com/docs#guide-installation) before running a desktop project. Use `capillary doctor` to check the toolchain. The SDK examples live under `$(brew --prefix capillary)/libexec/examples`.

To update, run `brew upgrade capillary`. To remove the SDK, run `brew uninstall capillary`. Keep projects in a separate directory.
