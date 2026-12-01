class Orbit < Formula
  desc "Terminal music player with gapless playback, a 10-band EQ and offline radio"
  homepage "https://github.com/sihooleebd/orbit"
  url "https://github.com/sihooleebd/orbit/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "5e291422f9a8867e738eeb8b560d370561759c463025e8f3416fe425557f83d4"
  license "MIT"
  head "https://github.com/sihooleebd/orbit.git", branch: "master"

  depends_on "rust" => :build

  on_linux do
    depends_on "pkg-config" => :build
    # rodio -> cpal -> ALSA, and souvlaki -> MPRIS over D-Bus.
    # Neither is needed on macOS (CoreAudio / MediaRemote).
    depends_on "alsa-lib"
    depends_on "dbus"
  end

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"orbit", "completions")
  end

  def caveats
    <<~EOS
      orbit plays a local library; point it at your music folder on first run.

      `orbit download <url>` shells out to yt-dlp, which is optional and not
      installed as a dependency:
        brew install yt-dlp
    EOS
  end

  test do
    assert_match "orbit #{version}", shell_output("#{bin}/orbit --version")
    assert_match "_orbit()", shell_output("#{bin}/orbit completions bash")
    assert_match "play", shell_output("#{bin}/orbit commands")
  end
end
