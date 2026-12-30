cask "gifme" do
  version "0.2.0"
  sha256 "ea38075e9db09355246ffd8645f3e45eccbbc27a17c733ca60cd50275bbac98c"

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
