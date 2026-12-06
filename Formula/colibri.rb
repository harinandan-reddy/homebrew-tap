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
      url "https://github.com/JustVugg/colibri/releases/download/v2.3.0/colibri-v2.3.0-macos-arm64.tar.gz"
      sha256 "979c2ee33e6e272de11769e7c96820bf1c16ca06256978f8fce35f6da8878fb3"
    end
  end

  on_linux do
    # Upstream ships x86_64 only.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/JustVugg/colibri/releases/download/v2.3.0/colibri-v2.3.0-linux-x86_64.tar.gz"
      sha256 "242fffa007a7fd03dc45b4f3ee9eaebc7b299e4c2fe499481c0c8c8f528de999"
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
