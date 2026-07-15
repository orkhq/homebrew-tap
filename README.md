# homebrew-tap

Homebrew tap for Ork.

## Install

```sh
brew install orkhq/tap/ork
```

Or tap first:

```sh
brew tap orkhq/tap
brew install ork
```

## Maintainers

This tap is updated from Ork release assets published by `orkhq/ork`.

The update flow is:

1. Ork publishes a GitHub release with macOS tarballs and `checksums.txt`.
2. The `Update ork formula` workflow is run with the release version.
3. The workflow updates `Formula/ork.rb`, tests it, and opens a pull request.
4. Merge the pull request to publish the Homebrew update.
