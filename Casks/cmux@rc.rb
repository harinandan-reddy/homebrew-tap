cask "cmux@rc" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.0-rc.4981855505301"
  sha256 arm:   "506b99f941d5816db6d0c5310e4a0096ff9f27dc99aa51fe9e3e4f6f3ac56195",
         intel: "c58dcdd1deda2e15640b4541a026e700ab736b4c9ab45c7072e3ed3a2fc15e46"

  url "https://github.com/manaflow-ai/cmux/releases/download/rc/cmux-rc-macos-#{arch}-#{version[/\d+$/]}.dmg"
  name "cmux RC"
  desc "Release candidate of the cmux terminal for AI coding agents"
  homepage "https://cmux.com/"

  livecheck do
    url "https://files.cmux.com/rc/appcast-#{arch}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "cmux RC.app"
  binary "#{appdir}/cmux RC.app/Contents/Resources/bin/cmux", target: "cmux-rc"

  uninstall quit: "com.cmuxterm.app.rc"

  zap trash: [
    "~/Library/Application Support/com.cmuxterm.app.rc",
    "~/Library/Caches/com.cmuxterm.app.rc",
    "~/Library/HTTPStorages/com.cmuxterm.app.rc",
    "~/Library/HTTPStorages/com.cmuxterm.app.rc.binarycookies",
    "~/Library/Preferences/com.cmuxterm.app.rc.plist",
    "~/Library/WebKit/com.cmuxterm.app.rc",
  ]
end
