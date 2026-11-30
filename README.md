# Homebrew tap for PopCircles

This tap distributes the complete, target-specific PopCircles archives from verified GitHub releases.

## Maintainer update

After a release is published and its signature, provenance, asset inventory, and checksums have been verified, stage a formula update from the PopCircles checkout:

```sh
mise run homebrew:update -- --tag vX.Y.Z --tap /path/to/homebrew-popcircles
```

Review the generated formula and its release URLs/checksums before opening a pull request. Do not update this tap from a draft release.
