# Homebrew formula for the Selara CLI (selara init / run / key / serve).
# Rendered by scripts/release/render-homebrew.sh at release time.
class Selara < Formula
  desc "CLI for Selara, the hotkey-driven LLM writing assistant"
  homepage "https://github.com/snowopsdev/selara"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/snowopsdev/selara/releases/download/v#{version}/selara-#{version}-macos-arm64.tar.gz"
      sha256 "b994edb828beaee4a8c691f1a2d66ddbd857402fbb8df37b635dbbbde76688fa"
    end
  end

  def install
    bin.install "selara"
    if File.exist?("selara-codex")
      libexec.install "selara-codex"
      doc.install Dir["selara-codex.*"]
    end
    doc.install "README.md"
  end

  test do
    assert_match "selara", shell_output("#{bin}/selara --help")
  end
end
