# Mailwoman Homebrew Tap

Official Homebrew tap for [Mailwoman](https://mailwoman.post), the offline neural postal-address parser, geocoder, and POI search CLI.

## Install

```bash
brew tap mailwoman/tap
brew install mailwoman
```

Or install in a single command:

```bash
brew install mailwoman/tap/mailwoman
```

This installs both the `mailwoman` and `mw` CLI executables.

## Upgrade

```bash
brew update
brew upgrade mailwoman
```

## Quick Verification

```bash
mailwoman --version
mailwoman parse "350 5th Ave, New York, NY 10118"
```

## Documentation

Full CLI and library documentation lives at [mailwoman.post/docs](https://mailwoman.post/docs).

## License

This Homebrew tap repository is licensed under `MIT` (see [`LICENSE`](./LICENSE)). The installed `mailwoman` CLI package remains dual-licensed under `AGPL-3.0-only OR LicenseRef-Commercial` (contact `hello@sister.software` for commercial licensing).
