# homebrew-tap

Personal Homebrew tap. Add it once with `brew tap harinandan-reddy/tap`, or use the full name in each install command as shown below.

## Formulae

### cc-sessions

A formula for [cc-sessions](https://github.com/chronologos/cc-sessions), a fast command line tool that lists and resumes Claude Code sessions across all projects. It installs the prebuilt release binary for macOS and Linux. Upstream ships only an ARM build for macOS, so Intel Macs run it under Rosetta.

    brew install harinandan-reddy/tap/cc-sessions

The same GitHub Actions workflow checks for new releases and bumps the formula version and checksums automatically.

### clampshell

A formula for [clampshell](https://github.com/harinandan-reddy/clampshell), a command line tool that keeps an external display in a mode its cable and adapter can actually carry, for example no more than 120 Hz and 10-bit on a TV behind a USB-C to HDMI adapter. It installs the prebuilt release for Apple silicon Macs with shell completions, and `brew services start clampshell` runs its watcher at login.

    brew install harinandan-reddy/tap/clampshell

The same GitHub Actions workflow checks for new releases and bumps the formula version and checksum automatically.

### codegraph

A formula for [codegraph](https://github.com/colbymchenry/codegraph), a local code knowledge graph that AI coding agents query instead of searching files. It installs the prebuilt release bundle, which includes its own Node runtime, for macOS and Linux on ARM and Intel.

    brew install harinandan-reddy/tap/codegraph

The same GitHub Actions workflow checks for new releases and bumps the formula version and checksums automatically.

### colibri

A formula for [colibri](https://github.com/JustVugg/colibri), a small C engine that runs very large mixture-of-experts language models on your own hardware by streaming the experts from disk. It installs the prebuilt release for macOS on Apple Silicon and Linux on x86_64, and puts the `coli` command on your PATH. It needs Python 3, and on macOS it needs Homebrew's `libomp`. Both are installed for you.

    brew install harinandan-reddy/tap/colibri

The same GitHub Actions workflow checks for new releases and bumps the formula version and checksums automatically.

### JetBrains Air CLI

A formula for the [Air CLI](https://www.jetbrains.com/air/), which connects AI coding agents such as Claude Code, Codex and Junie to JetBrains Air through a local proxy. It installs the prebuilt release binary for macOS and Linux, on ARM and Intel, and puts the `air` command on your PATH. Homebrew's `air` formula, an R code formatter, also installs an `air` command, so the two formulas conflict.

    brew install harinandan-reddy/tap/air-cli

Air normally updates itself by running JetBrains' install script, which always writes a second copy to `~/.local/bin/air`. That copy would then shadow the Homebrew one. To stop this, the `air` command is a small wrapper that pins Air's release track to version 3.0.0 whenever the track is unset or names a channel. Air never downgrades automatically, so a pin older than the installed version turns automatic updates off. Upgrade with `brew upgrade air-cli` rather than `air update`, because `air update` would offer to install 3.0.0 into `~/.local/bin`.

Air writes the path `~/.local/bin/air` into the agent configs it sets up, for example Claude Code's `apiKeyHelper`, whatever path Air was installed at. Homebrew can't create files in your home directory, so after installing, link that path to the Homebrew wrapper:

    mkdir -p ~/.local/bin && ln -sf "$(brew --prefix)/bin/air" ~/.local/bin/air

Running `air update` by hand replaces this link with a separate copy of Air. If that happens, delete the copy and create the link again.

`brew uninstall` can't remove files from your home directory. Run `air uninstall` first: it removes Air's configuration from your agents, its data in `~/.jetbrains-central` and the `~/.local/bin/air` link, but leaves Homebrew's files alone. Then run `brew uninstall air-cli`.

The same GitHub Actions workflow reads the version that JetBrains publishes for the stable channel and bumps the formula version and checksums automatically. The checksums come from the `.sha256` files JetBrains publishes next to each download.

### JetBrains Air Context CLI

A formula for the [Air Context CLI](https://github.com/JetBrains/context), `jbcontext`, which indexes code for semantic search and serves it to AI coding agents over MCP. It installs the prebuilt release binary for macOS and Linux, on ARM and Intel.

    brew install harinandan-reddy/tap/jbcontext

The CLI normally downloads updates into `~/.jbcontext/versions`. Homebrew's copy never runs those builds, so the downloads would only waste space. The `jbcontext` command is a small wrapper that turns automatic updates off in the CLI's settings whenever they are on. Upgrade with `brew upgrade jbcontext` rather than `jbcontext upgrade`.

The CLI expects its command at `~/.jbcontext/bin/jbcontext`, and `jbcontext doctor` warns that it is not on your PATH until it finds it there. After installing, link it to the Homebrew wrapper:

    mkdir -p ~/.jbcontext/bin && ln -sf "$(brew --prefix)/bin/jbcontext" ~/.jbcontext/bin/jbcontext

The CLI has no uninstall command, and `brew uninstall` can't remove files from your home directory. To remove everything, run `jbcontext remove-agent` to take it out of your agents, then `brew uninstall jbcontext`, then `rm -rf ~/.jbcontext` to delete the link, settings, credentials and local indexes.

The same GitHub Actions workflow reads the version that JetBrains publishes for the release channel and bumps the formula version and checksums automatically. The checksums come from the `.sha256` files JetBrains publishes next to each download.

### SCIP tools

Formulas for the [SCIP](https://github.com/scip-code/scip) code intelligence protocol.

    brew install harinandan-reddy/tap/scip       # SCIP CLI
    brew install harinandan-reddy/tap/scip-java  # indexer for Java, Scala and Kotlin

- `scip` is the SCIP command line tool. It installs the prebuilt release binary for macOS and Linux, on Intel and ARM.
- `scip-java` is the [SCIP indexer for Java, Scala and Kotlin](https://github.com/scip-code/scip-java). It installs the release launcher and depends on Homebrew's `openjdk`, which it uses to run.

The same GitHub Actions workflow checks for new releases of both and bumps the formula version and checksums automatically.

### SigNoz MCP Server

A formula for the [SigNoz MCP server](https://github.com/SigNoz/signoz-mcp-server). It lets MCP clients such as Claude or Cursor query your SigNoz observability data. The formula installs the prebuilt release binary for macOS and Linux, on both Intel (amd64) and ARM (arm64).

    brew install harinandan-reddy/tap/signoz-mcp-server

A GitHub Actions workflow checks for new SigNoz releases and bumps the formula version and checksums automatically.

## Casks

### AppContext

A cask for [AppContext](https://appcontext.dev/), a menu bar app that gives AI coding assistants live screenshots and logs from the iOS Simulator and Chrome, and manages MCP servers. It needs macOS 13 (Ventura) or newer and supports Apple Silicon and Intel. The app updates itself.

    brew install --cask harinandan-reddy/tap/appcontext

The same GitHub Actions workflow bumps the cask version and checksum automatically. The checksum comes from the digest GitHub shows for the DMG asset.

### cmux RC

A cask for the release candidate channel of [cmux](https://cmux.com/), a native macOS terminal with vertical tabs and notifications for AI coding agents. It needs macOS 14 (Sonoma) or newer and supports Apple Silicon and Intel. The app is installed as `cmux RC.app` and the command line tool is linked as `cmux-rc`, so it can sit next to a stable cmux install. The app updates itself.

    brew install --cask harinandan-reddy/tap/cmux@rc

The same GitHub Actions workflow reads the cmux RC update feed and bumps the cask version and checksums automatically. The checksums come from the digests GitHub shows for the DMG assets. The RC channel publishes builds only while a release is being prepared, so the cask can go weeks without an update.

### JetBrains Junie CLI

Casks for the [Junie CLI](https://www.jetbrains.com/junie), JetBrains' coding agent. They support macOS only. Each cask installs one release channel and puts a `junie` command on your PATH. The casks conflict with each other, so only one channel can be installed at a time.

    brew install --cask harinandan-reddy/tap/junie          # release
    brew install --cask harinandan-reddy/tap/junie@eap      # EAP
    brew install --cask harinandan-reddy/tap/junie@nightly  # nightly

- `junie` is the stable release channel. Use it unless you need newer features.
- `junie@eap` is the early access channel. It gets new features before the stable release and may have bugs.
- `junie@nightly` is the nightly channel. It is the newest and least tested build.

The `junie` command is a small wrapper that turns off Junie's built-in self-update, so Homebrew handles upgrades. Casks are used instead of formulas because Homebrew would break the code signature on Junie's macOS app bundle, and macOS would then refuse to run it. A script in `.github/gen.sh` regenerates the casks from the JetBrains GitHub releases, and a scheduled workflow commits any changes.

Uninstalling normally keeps your settings and logs in `~/.junie`. Uninstall with `--zap` to delete that directory too.

### Kanban Code

A cask for [Kanban Code](https://github.com/langwatch/kanban-code), a macOS app with a kanban board for running several Claude Code agents in parallel. It needs macOS 26 (Tahoe) and installs Homebrew's `node` for you. It also puts a `kanban` command on your PATH. Claude Code must be installed separately. The app is not notarized, so the cask prints the command to clear the quarantine flag if macOS blocks it.

    brew install --cask harinandan-reddy/tap/kanban-code

The same GitHub Actions workflow bumps the cask version and checksum automatically.

### Launchyard

A cask for [Launchyard](https://github.com/jayhickey/Launchyard), a native macOS app for managing launchd services. It needs macOS 14 or newer. The app is not notarized, so the cask prints the command to clear the quarantine flag if macOS blocks it.

    brew install --cask harinandan-reddy/tap/launchyard

The same GitHub Actions workflow bumps the cask version and checksum automatically. The checksum comes from the digest GitHub shows for the release asset.

### MarkText

A cask for [MarkText](https://github.com/marktext/marktext), a Markdown editor. It needs macOS 12 (Monterey) or newer and supports Apple Silicon and Intel. The app is not notarized, so the cask prints the command to clear the quarantine flag if macOS blocks it.

    brew install --cask harinandan-reddy/tap/marktext

The same GitHub Actions workflow bumps the cask version and checksums automatically. Only stable releases are tracked, so release candidates are skipped.

### MCP Orchestrator

A cask for [MCP Orchestrator](https://mcporchestrator.app/), a native macOS app that manages MCP servers and agent skills for Claude, Cursor, Codex and other agents from one place. It needs macOS 15 (Sequoia) or newer and supports Apple Silicon and Intel. The app updates itself through Sparkle.

    brew install --cask harinandan-reddy/tap/mcp-orchestrator

The app is not published on GitHub, so a separate script in the same GitHub Actions workflow reads the app's Sparkle appcast to find new versions. The appcast does not include a checksum, so the script downloads the DMG and computes it.

### Multica

A cask for [Multica](https://github.com/multica-ai/multica), a desktop app for managing AI agents as teammates. It needs macOS 12 (Monterey) or newer and supports Apple Silicon and Intel.

    brew install --cask harinandan-reddy/tap/multica-desktop

The same GitHub Actions workflow bumps the cask version and checksums automatically.

### Paisa

A cask for [Paisa](https://paisa.fyi/), a personal finance manager. It supports macOS on Apple Silicon and Intel.

    brew install --cask harinandan-reddy/tap/paisa

The same GitHub Actions workflow bumps the cask version and checksums automatically.

### Red Panda C++

A cask for [Red Panda C++](https://github.com/royqh1979/RedPanda-CPP), a cross-platform C++ IDE. It needs macOS 14 (Sonoma) or newer. Upstream does not ship a macOS build, so a workflow in this tap builds the app from source and publishes it as a release on this repository, and the cask installs that build. The app is ad-hoc signed and not notarized, so the cask prints the command to clear the quarantine flag if macOS blocks it. You also need a C++ compiler, for example from `xcode-select --install`.

    brew install --cask harinandan-reddy/tap/redpanda-cpp
