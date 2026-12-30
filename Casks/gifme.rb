cask "gifme" do
  version "0.3.1"
  sha256 "30590c0b2ba62ddda16b9da723fd6b299f5d1bfc2c283f475354d0428e162121"

  url "https://github.com/ilja/gifme/releases/download/v#{version}/Gifme-#{version}.zip"
  name "Gifme"
  desc "Record a part of the screen and save it as a GIF"
  homepage "https://github.com/ilja/gifme"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Gifme.app"

  # Gifme is signed but not notarized by Apple, so macOS refuses to open it
  # while it has the mark of a download. This takes that mark away.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Gifme.app"]
  end

  uninstall quit: "com.github.ilja.gifme"

  zap trash: [
    "~/Library/Preferences/com.github.ilja.gifme.plist",
    "~/Library/Saved Application State/com.github.ilja.gifme.savedState",
  ]
end
