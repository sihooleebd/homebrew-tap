# homebrew-tap

Homebrew formulae and casks for [@sihooleebd](https://github.com/sihooleebd)'s projects.

```sh
brew tap sihooleebd/tap
brew install orbit
```

Or without tapping first:

```sh
brew install sihooleebd/tap/orbit
```

## Formulae

| Formula | Description |
| :------ | :---------- |
| [`orbit`](Formula/orbit.rb) | Terminal music player with gapless playback, a 10-band EQ and offline radio |

## Casks

| Cask | Description |
| :--- | :---------- |
| [`textream`](Casks/textream.rb) | Teleprompter with Korean/English speech tracking and rehearsal mode (Apple Silicon, macOS 15+) |

```sh
brew trust sihooleebd/tap   # newer Homebrew refuses untrusted taps
brew install --cask sihooleebd/tap/textream
```

Use the full name: plain `textream` resolves to the upstream cask in homebrew/cask.
The app is ad-hoc signed, not notarized; the cask clears the quarantine flag on install.

## Notes

Builds from source via `cargo`, so a first install takes a few minutes.

On Linux, `alsa-lib` and `dbus` are pulled in for audio output and MPRIS media
keys. macOS uses CoreAudio and MediaRemote and needs neither.

`orbit download` requires `yt-dlp`, which is intentionally not a dependency —
install it separately if you want that feature.

## Latest from master

```sh
brew install --HEAD sihooleebd/tap/orbit
```
