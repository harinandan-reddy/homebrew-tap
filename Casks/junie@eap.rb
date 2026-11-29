cask "junie@eap" do
  arch arm: "aarch64", intel: "amd64"

  version "4231.2"
  sha256 arm:   "611611a09179a4230c9677f5d09b853a2656e4967b8009ce27a77b3b7a33214e",
         intel: "68686eee5b5d7baa4db42d9064163b5234e06235e25d26dd30b4bb6b9f63d5bf"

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
