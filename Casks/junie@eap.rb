cask "junie@eap" do
  arch arm: "aarch64", intel: "amd64"

  version "4327.9"
  sha256 arm:   "aea7074e7739cab20f36e7e814e8fe43d1fb786fade9c58668b03307a0578900",
         intel: "32cfba3947060f8619e0f4a1bb9f7cd3733115bb87aac83dd3a6463404f6db2d"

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
