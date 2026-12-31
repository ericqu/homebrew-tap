# ericqu's Homebrew tap

| Formula | Description |
|---|---|
| [`bring`](https://github.com/ericqu/bring_it_here) | Copies or moves recent files into the folder you are in |

```sh
brew install ericqu/tap/bring
```

Report problems with `bring` in [its own repository](https://github.com/ericqu/bring_it_here/issues).

## Release a new version

1. Open a pull request that changes `url` and `sha256` in the formula. GitHub Actions builds and tests the bottle.
2. When the checks pass, run the **brew pr-pull** workflow from the **Actions** tab with the pull request number. It uploads the bottle and adds the change to `main`. Leave the pull request unmerged: the workflow closes it.
