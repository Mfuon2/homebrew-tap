# Dataz for Homebrew

Register this repository as `mf/tap` once on each Mac. Include the URL so Homebrew uses the Dataz owner's repository.

```sh
brew tap mf/tap https://github.com/Mfuon2/homebrew-tap.git
```

## Stable

After the first [stable release](https://github.com/Mfuon2/dataz/releases/latest), install with `brew install --cask mf/tap/dataz`. For the short name, trust only the Dataz cask once and then install it.

```sh
brew trust --cask mf/tap/dataz
brew install --cask dataz
```

## Beta

```sh
brew install --cask mf/tap/dataz@beta
```

Both channels install `dataz.app`. Uninstall the current cask before changing channels. The tap checks published releases twice an hour and verifies the Intel and Apple Silicon disk images against their GitHub SHA-256 digests before updating each cask.
