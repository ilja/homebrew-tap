cask "tabslinger" do
  version "0.1.1"
  sha256 "1b03df74680dc8e9eb2564373533d56e4004acc848f48973cd995c6b7e71754a"

  url "https://github.com/ilja/tabslinger/releases/download/v#{version}/TabSlinger-mac-arm64.dmg"
  name "TabSlinger"
  desc "Guitar tablature editor with real-time modelled playback and MCP tools"
  homepage "https://ilja.github.io/tabslinger/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "TabSlinger.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/TabSlinger.app"]
  end

  uninstall quit: "dev.ilja.tabslinger"

  zap trash: [
    "~/Library/Application Support/dev.ilja.tabslinger",
    "~/Library/Preferences/dev.ilja.tabslinger.plist",
    "~/Library/Saved Application State/dev.ilja.tabslinger.savedState",
  ]
end
