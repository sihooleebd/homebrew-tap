cask "textream" do
  version "1.7.1.1"
  sha256 "1931a962d33d44e6c55ddd9337354c1db4759172d7e46f39a88d0f2e42b7f435"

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
