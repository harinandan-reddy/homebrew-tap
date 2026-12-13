cask "junie" do
  arch arm: "aarch64", intel: "amd64"

  version "4289.3"
  sha256 arm:   "63d1a5728d2e11b85a76911f8eb746dacaabbc516c3f2f5a1d4e02aeaa434806",
         intel: "599f48c72fb7fc6571666e7a924ef1818c3579fe8f3ad7ac270553d283568888"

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
