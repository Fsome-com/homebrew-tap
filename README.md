# FSOME Homebrew tap

```bash
brew install fsome-com/tap/fsome
fsome auth login
```

This installs the [FSOME command line](https://github.com/Fsome-com/fsome-cli). Update it with `brew upgrade fsome`.

## New release (maintainers)

After the new version is on npm:

```bash
V=1.0.1
curl -sL https://registry.npmjs.org/@fsome/cli/-/cli-$V.tgz | shasum -a 256
```

Put the version and the new sha256 in `Formula/fsome.rb`, then run `brew audit --strict fsome-com/tap/fsome` and `brew test fsome`.

Help: support@fsome.com
