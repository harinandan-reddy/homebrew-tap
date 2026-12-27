cask "junie@nightly" do
  arch arm: "aarch64", intel: "amd64"

  version "4433.1"
  sha256 arm:   "b6fd61bd9711070704e2c921468ff6f0ac96fb10803da6e9e719c12ed27c2fd2",
         intel: "afc0dea7f0db17dda45abbda83fee16c2a39b9269ab3d6bb8074e11c7794953c"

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
