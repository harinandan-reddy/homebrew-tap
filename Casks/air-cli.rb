cask "air-cli" do
  arch arm: "arm64", intel: "x86_64"

  version "3.2.0"
  sha256 arm:   "ee6ce3b73ad1e5fb0392e7095a0aefa8bb00b850aab53772c81e5a3cee36d9bc",
         intel: "9eaf944715a71d99905253cc1605618c361770666775e09d8af98679411fbe60"

  url "https://download.jetbrains.com/air-cli/#{version}/air-cli_#{version}_darwin_#{arch}.tar.gz"
  name "Air CLI"
  desc "Connect AI coding agents to JetBrains Air and JetBrains AI"
  homepage "https://www.jetbrains.com/air/"

  livecheck do
    url "https://download.jetbrains.com/air-cli/stable/version.txt"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  binary "air-brew", target: "air"
  # Air writes this path into the agent configs it sets up, such as Claude Code's apiKeyHelper.
  binary "air-brew", target: "~/.local/bin/air"

  # Air updates itself by running JetBrains' install.sh, which always writes ~/.local/bin/air.
  # The wrapper pins the release track to the oldest Air release whenever it is unset or names a
  # channel; Air never auto-downgrades, so it stops self-updating and Homebrew owns upgrades.
  # The binary is signed but not notarized, so macOS kills it while it carries the quarantine flag.
  preflight_steps do
    write_file "air-brew", <<~SH
      #!/bin/bash
      cfg="$HOME/.jetbrains-central/config.json"
      if ! grep -Eq '"release_track"[[:space:]]*:[[:space:]]*"[0-9]' "$cfg" 2>/dev/null; then
        "{{staged_path}}/air" config set release-track 3.0.0 >/dev/null 2>&1 || true
      fi
      exec "{{staged_path}}/air" "$@"
    SH
    set_permissions "air-brew", "0755"
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/air"], must_succeed: false
  end

  zap trash: [
    "~/.jetbrains-central",
    "~/Library/Caches/jetbrains-central",
  ]

  caveats <<~EOS
    The `air` command pins Air's release track to 3.0.0 so Air never updates
    itself. Upgrade with `brew upgrade --cask air-cli` instead of `air update`.

    Before `brew uninstall --zap`, run `air agents remove <agent>` for each agent
    you set up, so their configs stop calling Air.
  EOS
end
