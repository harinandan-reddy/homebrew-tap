class Clampshell < Formula
  desc "Keep an external display's link in a mode it can actually hold"
  homepage "https://github.com/harinandan-reddy/clampshell"
  url "https://github.com/harinandan-reddy/clampshell/releases/download/v0.3.0/clampshell-macos-arm64.tar.gz"
  sha256 "00a8dc360f97a0e99210d4ef28802e23c005b58be3cfba6519bcbc65d3c57bc7"
  license "MIT"

  # Uses Apple silicon display APIs (CADisplay, IOMobileFramebuffer).
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "clampshell"
    bash_completion.install "completions/clampshell.bash" => "clampshell"
    zsh_completion.install "completions/_clampshell"
    fish_completion.install "completions/clampshell.fish"
    pkgshare.install "completions/clampshell.ps1"
  end

  service do
    run [opt_bin/"clampshell", "watch"]
    keep_alive true
    process_type :interactive
    log_path var/"log/clampshell.log"
    error_log_path var/"log/clampshell.log"
  end

  def caveats
    <<~EOS
      Rules live in ~/.config/clampshell/config.json. Print an example with:
        clampshell config example

      Keep displays within the rules from login:
        brew services start clampshell

      PowerShell completion: add this line to $PROFILE
        . #{opt_pkgshare}/clampshell.ps1
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clampshell --version")
  end
end
