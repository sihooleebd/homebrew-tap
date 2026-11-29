cask "textream" do
  version "1.8.0"
  sha256 "d80c3cd0cd12ec21945112bb339200d20734933b3ead655450b0d34078b58db7"

  url "https://github.com/sihooleebd/textream/releases/download/v#{version}/Textream-#{version}.zip"
  name "Textream"
  desc "Teleprompter with Korean/English speech tracking and rehearsal mode"
  homepage "https://github.com/sihooleebd/textream"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Textream.app"

  # Ad-hoc signed, not notarized: Gatekeeper would block it otherwise.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Textream.app"], sudo: false
  end

  zap trash: [
    "~/Library/Preferences/dev.fka.textream.local.plist",
    "~/Library/Saved Application State/dev.fka.textream.local.savedState",
  ]
end
