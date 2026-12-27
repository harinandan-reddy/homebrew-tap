cask "junie@eap" do
  arch arm: "aarch64", intel: "amd64"

  version "4327.13"
  sha256 arm:   "3ed71f16d14b83b43768bb4c834a453e83b90ec29ba0d22208e5adbf43b43b2e",
         intel: "56e6da266f0299af55364f30aec5a825ae735f8ccbdaf4d1b28df3813d6c4e7b"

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
