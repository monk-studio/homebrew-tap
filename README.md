# Monk Studio Homebrew tap

```sh
brew tap monk-studio/tap
brew install --cask monk-studio/tap/<name>
```

| Cask | App |
| --- | --- |
| `cdr` | [CDR](https://github.com/monk-studio/cd-ripper): insert a CD, get a perfect copy in your own library |
| `finer` | [Finer](https://monk-studio.com/finer): native Jellyfin music player |
| `launcher` | [Launcher](https://github.com/monk-studio/launcher): native Spotlight replacement with Keep Awake |

Each app's release script updates its cask here (Finer's: `asc publish-web finer`, run by `asc prepare-release`).
