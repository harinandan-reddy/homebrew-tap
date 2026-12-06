cask "junie@nightly" do
  arch arm: "aarch64", intel: "amd64"

  version "4297.1"
  sha256 arm:   "ab79a9c6589773c60b0e91be8c9791a6c3ff138d85bfcab5ead7ce3752eb974b",
         intel: "ea0144ff6c7b115c446ca8cbe5c84a08ee3ab6a8ea36bfae8bb64383df6cbba4"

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
