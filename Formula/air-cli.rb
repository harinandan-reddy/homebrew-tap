class AirCli < Formula
  desc "Connect AI coding agents to JetBrains Air and JetBrains AI"
  homepage "https://www.jetbrains.com/air/"
  version "3.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.jetbrains.com/air-cli/3.2.0/air-cli_3.2.0_darwin_arm64.tar.gz"
      sha256 "ee6ce3b73ad1e5fb0392e7095a0aefa8bb00b850aab53772c81e5a3cee36d9bc"
    end
    on_intel do
      url "https://download.jetbrains.com/air-cli/3.2.0/air-cli_3.2.0_darwin_x86_64.tar.gz"
      sha256 "9eaf944715a71d99905253cc1605618c361770666775e09d8af98679411fbe60"
    end
  end

  on_linux do
    on_arm do
      url "https://download.jetbrains.com/air-cli/3.2.0/air-cli_3.2.0_linux_arm64.tar.gz"
      sha256 "7f3ed8687e30d92a34130e1292ef14b3d83a08143960f4ebca419370c007b2d5"
    end
    on_intel do
      url "https://download.jetbrains.com/air-cli/3.2.0/air-cli_3.2.0_linux_x86_64.tar.gz"
      sha256 "f3ab7647df9958eb829f0b60e4bc74108e9f3f15d604c3a3c85ff9f0273b3b41"
    end
  end

  conflicts_with "air", because: "both install an `air` binary"

  def install
    libexec.install "air"
    # Air updates itself by running JetBrains' install.sh, which always writes ~/.local/bin/air
    # and would shadow this copy. Pinning the release track to the oldest Air release stops that,
    # because Air never auto-downgrades. The wrapper re-applies the pin whenever the track is
    # unset or names a channel, so Homebrew stays in charge of upgrades.
    (bin/"air").write <<~SH
      #!/bin/bash
      cfg="$HOME/.jetbrains-central/config.json"
      if ! grep -Eq '"release_track"[[:space:]]*:[[:space:]]*"[0-9]' "$cfg" 2>/dev/null; then
        "#{opt_libexec}/air" config set release-track 3.0.0 >/dev/null 2>&1 || true
      fi
      exec "#{opt_libexec}/air" "$@"
    SH
    generate_completions_from_executable(libexec/"air", "completion")
  end

  def caveats
    <<~EOS
      The `air` wrapper pins Air's release track to 3.0.0 so Air never installs
      updates into ~/.local/bin. Upgrade with `brew upgrade air-cli` instead of
      `air update`.

      Air writes ~/.local/bin/air into agent configs (such as Claude Code's
      apiKeyHelper), so link it to the Homebrew wrapper:
        mkdir -p ~/.local/bin && ln -sf #{HOMEBREW_PREFIX}/bin/air ~/.local/bin/air

      To uninstall, run `air uninstall` (removes the link, agent configs and data),
      then `brew uninstall air-cli`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/air --version")
    assert_match "3.0.0", shell_output("#{bin}/air config")
  end
end
