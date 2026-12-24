# Homebrew tap for Lalabase

Installs the [Lalabase CLI](https://github.com/lalabase/lalabase-cli), the
terminal client for [Lalabase](https://github.com/lalabase/lalabase), on macOS
and Linux:

```sh
brew install lalabase/tap/lalabase
```

`brew upgrade lalabase` brings a new version, `brew uninstall lalabase` removes
the program. Your settings in `~/.config/lalabase` stay. How to connect it to
your server is in the
[README of the CLI](https://github.com/lalabase/lalabase-cli#getting-started).

Homebrew installs the archive of the
[release](https://github.com/lalabase/lalabase-cli/releases) and checks it
against the checksum in the formula. Nothing is built on your machine.

## A new version

After a release of the CLI, with its tag:

```sh
scripts/update v0.2.0
git commit -am "lalabase 0.2.0" && git push
```

The test workflow then installs it on Linux and macOS.

## License

MIT, see [LICENSE](LICENSE).
