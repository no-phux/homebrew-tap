# no-phux Homebrew tap

Official Homebrew tap for [phux](https://github.com/no-phux/phux): terminals
as objects on a wire.

```sh
brew install no-phux/tap/phux
brew install --cask no-phux/tap/phux-rune
```

On Homebrew 6 and later, `brew install no-phux/tap/phux` trusts only the
`phux` formula, and `brew install --cask no-phux/tap/phux-rune` trusts
only the `phux-rune` cask. Short names need `brew trust --formula` or
`brew trust --cask` first:

```sh
brew trust --formula no-phux/tap/phux
brew install phux
brew trust --cask no-phux/tap/phux-rune
brew install --cask phux-rune
```

| Package | What |
|---|---|
| [`phux`](Formula/phux.rb) | Libghostty-backed terminal control plane (macOS arm64, Linux arm64/x64) |
| [`phux-rune`](Casks/phux-rune.rb) | Phux Rune, the desktop app, from the signed, notarized DMG (Apple Silicon, macOS 14+) |

The CLI and Rune follow independent stable release channels. Both are
rediscovered automatically every fifteen minutes; no upstream tap token is
needed. GitHub may delay scheduled runs.

## Moving from Phux Desktop, Cockpit or `phall1/tap`

The GPUI desktop app and Cockpit are retired. `phux-rune` replaces the old
`phux-desktop` and `phux-cockpit` casks; Homebrew's cask rename metadata
migrates existing installations on upgrade. To switch explicitly:

```sh
brew uninstall --cask phux-desktop
brew install --cask no-phux/tap/phux-rune
```

Rune updates itself in place, so `brew upgrade` leaves it alone unless you
pass `--greedy`.

If you still use `phall1/tap`, reinstall the CLI from its canonical name:

```sh
brew reinstall no-phux/tap/phux
```

Do not untap `phall1/tap`: it continues to provide its other tools.

Every package is generated from a verified public GitHub release. CI proves the
committed files reproduce byte-for-byte; see
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the update and verification
contract.
