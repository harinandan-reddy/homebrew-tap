class Jbcontext < Formula
  desc "JetBrains Air Context CLI for code indexing and semantic search"
  homepage "https://github.com/JetBrains/context"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.jetbrains.com/jetbrains-context/builds/v0.9.28.2215/context-native-macos-arm64-0.9.28.2215"
      sha256 "9f5866a215f8f7b32c456054fc6e5f8b963c267505b9807627b4f80fca6e6357"
    end
    on_intel do
      url "https://download.jetbrains.com/jetbrains-context/builds/v0.9.28.2215/context-native-macos-x64-0.9.28.2215"
      sha256 "6536e8caab6e6d8666d01f6d9809604fd12125cc921e5b60a3668731d9bbcfa7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.jetbrains.com/jetbrains-context/builds/v0.9.28.2215/context-native-linux-arm64-0.9.28.2215"
      sha256 "27189746663163395a0dfeded42788f1bdd81c3d5a372d2315934f3bb4284475"
    end
    on_intel do
      url "https://download.jetbrains.com/jetbrains-context/builds/v0.9.28.2215/context-native-linux-x64-0.9.28.2215"
      sha256 "adc129497e6ba57205fd44ad43a703c45fedf4bd25cfa2421e40290be43fe8d5"
    end
  end

  def install
    libexec.install Dir["context-native-*"].first => "jbcontext"
    chmod 0755, libexec/"jbcontext"
    # The CLI updates itself into ~/.jbcontext/versions. Homebrew's copy never runs those builds,
    # but the downloads are wasted, so the wrapper turns automatic updates off in the CLI's config
    # (and through the environment) whenever they are not already off.
    (bin/"jbcontext").write <<~SH
      #!/bin/bash
      export JBCONTEXT_AUTO_UPDATE=false
      cfg="${JBCONTEXT_HOME:-$HOME/.jbcontext}/config.json"
      if ! grep -Eq '"autoUpdate"[[:space:]]*:[[:space:]]*false' "$cfg" 2>/dev/null; then
        "#{opt_libexec}/jbcontext" config set updates.auto-update false >/dev/null 2>&1 || true
      fi
      exec "#{opt_libexec}/jbcontext" "$@"
    SH
  end

  def caveats
    <<~EOS
      The `jbcontext` wrapper turns off the CLI's automatic updates.
      Upgrade with `brew upgrade jbcontext` instead of `jbcontext upgrade`.

      jbcontext expects its command at ~/.jbcontext/bin, so link it to the
      Homebrew wrapper:
        mkdir -p ~/.jbcontext/bin && ln -sf #{HOMEBREW_PREFIX}/bin/jbcontext ~/.jbcontext/bin/jbcontext

      To uninstall, run `jbcontext remove-agent`, then `brew uninstall jbcontext`
      and `rm -rf ~/.jbcontext` (removes the link, settings and credentials).
    EOS
  end

  test do
    assert_match version.major_minor_patch.to_s, shell_output("#{bin}/jbcontext --version")
    assert_match "\"autoUpdate\":false", (testpath/".jbcontext/config.json").read
  end
end
