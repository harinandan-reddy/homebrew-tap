cask "junie@eap" do
  arch arm: "aarch64", intel: "amd64"

  version "4289.2"
  sha256 arm:   "ad17b6cd5b2ca3a51b7f2451685d9c7ab3873bcfaaeec3106989ae7a809ae490",
         intel: "1dd153b200599763471ea0531e34d8d237fd6ddfb73a2eb8fe6cd3ef9fbd911f"

  url "https://github.com/JetBrains/junie/releases/download/#{version}/junie-eap-#{version}-macos-#{arch}.zip"
  name "Junie CLI (eap)"
  desc "JetBrains Junie CLI (eap channel)"
  homepage "https://www.jetbrains.com/junie"

  conflicts_with cask: ["junie", "junie@nightly"]

  # Wrapper disables the binary's self-update so Homebrew owns upgrades.
  preflight_steps do
    write_file "junie-brew",
               "#!/bin/bash\nJUNIE_SKIP_UPDATE_CHECK=1 exec \"{{staged_path}}/Applications/junie.app/Contents/MacOS/junie\" \"$@\"\n"
    set_permissions "junie-brew", "0755"
  end

  binary "junie-brew", target: "junie"

  zap trash: "~/.junie"
end
