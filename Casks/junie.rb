cask "junie" do
  arch arm: "aarch64", intel: "amd64"

  version "4231.3"
  sha256 arm:   "19018a64352ece5647e7c44a96f6c9560e4da26a381dcf9bfe254bbe8113ce8b",
         intel: "e0a520a4d5f855deeac1ead69b7ce89a2a83f5149cccc94e5b6ce8876bf90d61"

  url "https://github.com/JetBrains/junie/releases/download/#{version}/junie-release-#{version}-macos-#{arch}.zip"
  name "Junie CLI (release)"
  desc "JetBrains Junie CLI (release channel)"
  homepage "https://www.jetbrains.com/junie"

  conflicts_with cask: ["junie@eap", "junie@nightly"]

  # Wrapper disables the binary's self-update so Homebrew owns upgrades.
  preflight_steps do
    write_file "junie-brew",
               "#!/bin/bash\nJUNIE_SKIP_UPDATE_CHECK=1 exec \"{{staged_path}}/Applications/junie.app/Contents/MacOS/junie\" \"$@\"\n"
    set_permissions "junie-brew", "0755"
  end

  binary "junie-brew", target: "junie"

  zap trash: "~/.junie"
end
