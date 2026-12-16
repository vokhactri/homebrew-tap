# vokhactri/homebrew-tap

My personal Homebrew tap for macOS.

| Package | Type | Description |
| --- | --- | --- |
| [`zshellcheck`](https://github.com/afadesigns/zshellcheck) | formula | Linter for Zsh scripts |

## Install

```sh
brew tap vokhactri/tap
brew trust vokhactri/tap
brew install vokhactri/tap/<name>
```

## Updates

A GitHub Actions workflow checks for new upstream releases every two hours and commits the new
version and sha256 values. If a release doesn't have its macOS files yet, the Action tries again on the
next run.
