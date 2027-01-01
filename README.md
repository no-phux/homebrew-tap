# no-phux Homebrew tap

Official Homebrew tap for [phux](https://github.com/no-phux/phux): terminals
as objects on a wire.

```sh
brew install no-phux/tap/phux          # the command line
brew install --cask no-phux/tap/phux   # the desktop app, with the command line
```

On Homebrew 6 and later, these trust only the package that you name. Short
names need `brew trust` first:

```sh
brew trust --formula no-phux/tap/phux
brew install phux
brew trust --cask no-phux/tap/phux
brew install --cask phux
```

| Package | What |
|---|---|
| [`phux`](Formula/phux.rb), a formula | The command line and server (macOS arm64, Linux arm64/x64) |
| [`phux`](Casks/phux.rb), a cask | Phux, the desktop app, signed and notarized (Apple Silicon, macOS 14.4+) |

Both come out together, under the same version, and `brew upgrade` brings both.
New releases are found every fifteen minutes; no upstream tap token is needed.
GitHub may delay scheduled runs.

## Moving from an older desktop app or `phall1/tap`

There is one desktop app now, called Phux. The older casks `phux-rune`,
`phux-blood`, `phux-desktop` and `phux-cockpit` are its former names, and
Homebrew moves you over at the next `brew upgrade --greedy`.

If an older Phux is in `/Applications` and did not come from Homebrew, move it
to the Trash first, then install the cask.

If you still use `phall1/tap`, reinstall the CLI from its canonical name:

```sh
brew reinstall no-phux/tap/phux
```

Do not untap `phall1/tap`: it continues to provide its other tools.

Every package is generated from a verified public GitHub release. CI proves the
committed files reproduce byte-for-byte; see
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the update and verification
contract.
