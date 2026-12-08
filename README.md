# Homebrew tap for Pandra

[Pandra](https://pandra.io) builds, shares, and runs declarative, portable, and reproducible AI agents. To install it with [Homebrew](https://brew.sh) on macOS or Linux:

```sh
brew install pandra-io/tap/pandra
```

To upgrade:

```sh
brew upgrade --cask pandra
```

If you installed Pandra from this tap while it was a formula, switch to the cask once:

```sh
brew unlink pandra
brew install --cask pandra-io/tap/pandra && brew uninstall --formula --force pandra
```

If the cask fails to install, `brew link pandra` puts the formula back.

The cask installs the binaries that [pandra-io/pandra](https://github.com/pandra-io/pandra) releases. On macOS the cask removes the quarantine attribute from the binary after the download, since the binary is not notarized. Other ways to install Pandra are in its [installation guide](https://pandra.io/installation).

## For maintainers

`Casks/pandra.rb` is written by the `Update` workflow, never by hand. After a release of pandra-io/pandra is published, point the cask at it:

```sh
gh workflow run update.yml --repo pandra-io/homebrew-tap -f version=X.Y.Z
```

The workflow downloads the release's archives, checks each against the release's `sha256.sum` and its build provenance attestation from pandra-io/pandra's `release.yml`, and commits the new cask.
