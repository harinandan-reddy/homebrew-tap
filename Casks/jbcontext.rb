cask "jbcontext" do
  arch arm: "arm64", intel: "x64"

  version "0.9.28.2215"
  sha256 arm:   "9f5866a215f8f7b32c456054fc6e5f8b963c267505b9807627b4f80fca6e6357",
         intel: "6536e8caab6e6d8666d01f6d9809604fd12125cc921e5b60a3668731d9bbcfa7"

  url "https://download.jetbrains.com/jetbrains-context/builds/v#{version}/context-native-macos-#{arch}-#{version}"
  name "Air Context CLI"
  desc "JetBrains Air Context CLI for code indexing and semantic search"
  homepage "https://github.com/JetBrains/context"

  livecheck do
    url "https://download.jetbrains.com/jetbrains-context/release/version.txt"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  binary "jbcontext-brew", target: "jbcontext"
  # The CLI looks for its command here (`jbcontext doctor` checks it).
  binary "jbcontext-brew", target: "~/.jbcontext/bin/jbcontext"

  # The CLI downloads updates into ~/.jbcontext/versions, which this install never runs. The
  # wrapper turns automatic updates off in the CLI's config (and the environment) when they are on.
  preflight_steps do
    write_file "jbcontext-brew", <<~SH
      #!/bin/bash
      export JBCONTEXT_AUTO_UPDATE=false
      bin="{{staged_path}}/context-native-macos-#{arch}-#{version}"
      cfg="${JBCONTEXT_HOME:-$HOME/.jbcontext}/config.json"
      if ! grep -Eq '"autoUpdate"[[:space:]]*:[[:space:]]*false' "$cfg" 2>/dev/null; then
        "$bin" config set updates.auto-update false >/dev/null 2>&1 || true
      fi
      exec "$bin" "$@"
    SH
    set_permissions ["jbcontext-brew", "context-native-macos-#{arch}-#{version}"], "0755"
  end

  zap trash: "~/.jbcontext"

  caveats <<~EOS
    The `jbcontext` command turns off the CLI's automatic updates.
    Upgrade with `brew upgrade --cask jbcontext` instead of `jbcontext upgrade`.

    Before `brew uninstall --zap`, run `jbcontext remove-agent` so your agents
    stop calling it.
  EOS
end
