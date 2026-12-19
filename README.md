# xiray/tap

Homebrew tap for [Slot](https://github.com/xiray/slot) — a lightweight macOS text expander.

## Install

```bash
brew install --cask xiray/tap/slot
```

Homebrew adds the tap automatically. To tap it explicitly first:

```bash
brew tap xiray/tap
brew install --cask slot
```

## Upgrade

```bash
brew upgrade --cask slot
```

## Uninstall

```bash
brew uninstall --cask slot
```

To also remove user data (settings, preferences, caches):

```bash
brew uninstall --zap --cask slot
```

## Notes

Slot requires macOS 13 (Ventura) or later. It is signed with a local self-signed
certificate and is not notarized, so the first launch may need a right-click → Open
in Finder or approval under System Settings → Privacy & Security.

## Updating the cask

After publishing a new GitHub release in [xiray/slot](https://github.com/xiray/slot),
update `version` and `sha256` in [`Casks/slot.rb`](Casks/slot.rb):

```bash
shasum -a 256 Slot-<version>.zip
```
