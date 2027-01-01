# Architecture

This repository is the narrowly scoped, official Homebrew tap for Phux. It
contains the CLI formula and the cask of the desktop app, both released from
[`no-phux/phux`](https://github.com/no-phux/phux). Mobile apps, FFI archives,
agent integrations and brand assets are not Homebrew packages.

## Generated and verified

Do not edit files in `Formula/` or `Casks/` by hand. Each one is generated
from a public release and CI rejects a file that does not reproduce exactly.

[`update-packages.yml`](../.github/workflows/update-packages.yml) discovers
new releases every fifteen minutes and also accepts `tap-release`,
and `phux-release` dispatches. For each package it:

1. resolves the matching, stable, non-draft release;
2. verifies every artifact URL and SHA-256 digest;
3. renders the formula or cask; and
4. commits the update with a race-safe rebase-and-push retry.

`tools/phux.json` is the CLI and `tools/phux-app.json` the desktop app of the same
`vX.Y.Z` releases. Both verify downloaded artifacts against their release-side `.sha256` sidecars.
Artifact URLs must match the exact canonical GitHub release URL, so a
repository move is a validation failure, not a silent trust change.

The cask installs `Phux.app` from the signed, notarized archive that `phux update`
takes too; in there the app still has its former name. The app runs the `phux`
command, so the cask depends on the formula. It has no `auto_updates`: with a phux
from Homebrew the app leaves updates to Homebrew, so `brew upgrade` brings both. The
app needs macOS 14.4; Homebrew can only ask for 14, so a caveat says the rest.
It does not clear quarantine. `cask_renames.json` moves the casks of the older
desktop apps to this one.

## Local verification

The verification scripts need `gh`, `jq`, Ruby, and an authenticated GitHub
session:

```sh
bash .github/scripts/verify-renders.sh
bash .github/scripts/test/all.sh
```

The first command re-renders the versions committed in this repository and
diffs them. The second exercises dispatch selection, resolver failure modes,
the contract of the cask, and adding a package to scheduled discovery.
