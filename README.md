# homebrew-tap

Homebrew formulae for [@sihooleebd](https://github.com/sihooleebd)'s projects.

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
