cask "jbcontext" do
  arch arm: "arm64", intel: "x64"

  version "0.9.29.2276"
  sha256 arm:   "ea2ad03e909e20563959e9f3782f2f1e8685104162f6c35ed95d80172569c3b2",
         intel: "aa3352aec8dc08a0f7499cf1a0cc36a9499ad9b8045f45245d7747f696edeb7f"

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
