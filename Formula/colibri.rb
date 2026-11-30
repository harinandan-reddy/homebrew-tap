class Colibri < Formula
  desc "Run frontier MoE models locally, pure C with experts streamed from disk"
  homepage "https://justvugg.github.io/colibri"
  license "Apache-2.0"

  depends_on "libomp" if OS.mac?
  depends_on "python@3.15"

  on_macos do
    # Upstream ships Apple Silicon only.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/JustVugg/colibri/releases/download/v2.2.0/colibri-v2.2.0-macos-arm64.tar.gz"
      sha256 "6fce6e344131e527f904d012e2701044345e615be5a2ca3611f6b2f905d864d9"
    end
  end

  on_linux do
    # Upstream ships x86_64 only.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/JustVugg/colibri/releases/download/v2.2.0/colibri-v2.2.0-linux-x86_64.tar.gz"
      sha256 "b1e2bc8a650b2b216e17357614cfcb4355a83fb9d3077d61f8e1d63beea14d72"
    end
  end

  def install
    libexec.install Dir["*"]
    python_bin = formula_opt_libexec("python@3.15")/"bin"
    (bin/"coli").write_env_script libexec/"coli", PATH: "#{python_bin}:$PATH"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coli --version")
  end
end
