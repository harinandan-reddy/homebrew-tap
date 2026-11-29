cask "junie" do
  arch arm: "aarch64", intel: "amd64"

  version "4171.7"
  sha256 arm:   "cc00af384815dd1df8489c339185eea201cbb613b38b78a0cd8f4b11d7e5aaa3",
         intel: "2a2c6a1084da1d3df6d34ad1b42edd9cf4070392aba5d6c9fdd7eeaf8c0c003c"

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
