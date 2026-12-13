cask "junie@nightly" do
  arch arm: "aarch64", intel: "amd64"

  version "4337.1"
  sha256 arm:   "9e0cbeb21650ff914d5a08d5261bde17e8560b3692e00149e26503f680662f61",
         intel: "ff15e306f8218bfc2c3a05b7f91b25db4b88e584c3f4cf93bc9aeff0cca34b46"

  url "https://github.com/JetBrains/junie/releases/download/#{version}/junie-nightly-#{version}-macos-#{arch}.zip"
  name "Junie CLI (nightly)"
  desc "JetBrains Junie CLI (nightly channel)"
  homepage "https://www.jetbrains.com/junie"

  conflicts_with cask: ["junie", "junie@eap"]

  # Wrapper disables the binary's self-update so Homebrew owns upgrades.
  preflight_steps do
    write_file "junie-brew",
               "#!/bin/bash\nJUNIE_SKIP_UPDATE_CHECK=1 exec \"{{staged_path}}/Applications/junie.app/Contents/MacOS/junie\" \"$@\"\n"
    set_permissions "junie-brew", "0755"
  end

  binary "junie-brew", target: "junie"

  zap trash: "~/.junie"
end
