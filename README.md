# homebrew-rweb

Homebrew tap for [rweb](https://github.com/lexlapax/rweb), a web client for Rex terminal sessions, reached
through Tailscale Serve or an SSH tunnel.

```sh
brew tap lexlapax/rweb
brew trust lexlapax/rweb     # Homebrew loads a third-party tap's formulae only once trusted
brew install rweb
rweb tailscale               # once, in a terminal: sets up and prints the `tailscale serve` line to run
brew services start rweb     # then keeps it running at login
```

Supported: macOS on Apple silicon, Linux x86-64. The formula installs rweb's release archive for the
platform, checked against the SHA-256 in the formula; the archives and their `SHA256SUMS` are on rweb's
[releases page](https://github.com/lexlapax/rweb/releases). How to use rweb: its
[user guide](https://github.com/lexlapax/rweb/blob/main/docs/user-guide.md).

`Formula/rweb.rb` is made by rweb's `tools/packaging.sh VERSION` from a signed release (it checks the
signature on `SHA256SUMS` first; see rweb's `packaging/README.md`), then copied here, checked with
`brew style` and `brew audit --strict`, committed and pushed.
