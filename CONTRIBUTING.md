# Contributing

Thanks for helping make studio nine better. This repository is the Homebrew tap:
the casks, the script that keeps them current, the README and its images. The
source of the paid apps is not here, but bug reports and ideas for them are
welcome in the issues.

## Report a bug or suggest something

[Open an issue](https://github.com/getstudionine/studionine/issues/new/choose) and
pick the form that fits. Please search the open issues first.

- **Contour, Echolock and Fader** are open source and have their own
  repositories: [contour](https://github.com/getstudionine/contour),
  [echolock](https://github.com/getstudionine/echolock) and
  [fader](https://github.com/getstudionine/fader).
- **Payments and licence keys:** email hello@getstudionine.com. Never post a
  licence key in an issue.
- **Security problems:** follow the [security policy](SECURITY.md) instead of
  opening an issue.

## Change a cask, the script or the README

1. Fork the repository and create a branch.
2. Make one focused change.
3. Test it (see below).
4. Open a pull request that says what changed and why.

For anything large, open an issue first so we can agree on it before you spend
time on it.

### Leave versions to the workflow

`scripts/bump_casks.py` runs on a schedule and updates `version` and `sha256` in
every cask from its newest release. You don't need to send version bumps.

### Test a cask

From your fork's folder, on a Mac:

```sh
brew style Casks/hush.rb        # use the cask you changed
```

To try the install, tap your local copy (commit your change first). If you
already have the studio nine tap, untap it before you start.

```sh
brew tap getstudionine/studionine "$(pwd)"
brew install --cask getstudionine/studionine/hush
brew uninstall --cask hush
```

### Test the script

It needs Python 3 and the [`gh` CLI](https://cli.github.com), signed in.

```sh
python3 scripts/bump_casks.py --dry-run
```

## Licence

Changes you contribute to the casks, scripts and workflows are shared under the
[MIT licence](LICENSE). The apps and artwork are not covered by it: see the
[README](README.md#-licence).

## Conduct

Everyone taking part is expected to follow the [code of conduct](CODE_OF_CONDUCT.md).
