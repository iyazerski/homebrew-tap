class Lspyx < Formula
  desc "Python code navigation and diagnostics for AI coding agents"
  homepage "https://github.com/iyazerski/lspyx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iyazerski/lspyx/releases/download/v0.7.0/lspyx-aarch64-apple-darwin.tar.gz"
      sha256 "4bf86171ffb87d000034f147533a2183f1e52b2398e4fcbae49bd40a6c7026e1"
    end
    on_intel do
      url "https://github.com/iyazerski/lspyx/releases/download/v0.7.0/lspyx-x86_64-apple-darwin.tar.gz"
      sha256 "8c5d0bb7a39ce6ab285839ccc3dffac62771cf3d5e9456b4f4ab453343072d28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iyazerski/lspyx/releases/download/v0.7.0/lspyx-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c48bfa3ed61ee8148cf7af712708a25e79a56ad7b744821011ade32cc6af8736"
    end
    on_intel do
      url "https://github.com/iyazerski/lspyx/releases/download/v0.7.0/lspyx-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4cb7cbde057900beb178da195bb977c9914913d1f70694a34278ce32558ed277"
    end
  end

  def install
    bin.install "lspyx"
  end

  def caveats
    <<~EOS
      lspyx runs ty and Ruff. It uses the ones in your project's .venv first,
      then the ones on your PATH. To install them with Homebrew:
        brew install ty ruff
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lspyx --version")
  end
end
