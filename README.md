# homebrew-kelix

Homebrew tap for installing `kelix` binaries from GitHub Releases.

## Install

```bash
brew tap keli/kelix
brew install kelix
```

If the tap repo name is `homebrew-kelix` under `keli`, this resolves to `keli/kelix` as the tap name.

## Update formula for a new release

1. Update `version` in `Formula/kelix.rb` to the new tag (for example `v0.2.0`).
2. Download macOS tarballs from the release page and compute checksums:

```bash
shasum -a 256 kelix-v0.2.0-aarch64-apple-darwin.tar.gz
shasum -a 256 kelix-v0.2.0-x86_64-apple-darwin.tar.gz
```

3. Replace both `sha256` placeholders in `Formula/kelix.rb`.
4. Commit and push the tap repo changes.
