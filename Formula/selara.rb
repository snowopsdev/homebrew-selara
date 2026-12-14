# Homebrew formula for the Selara CLI (selara init / run / key / serve).
# Rendered by scripts/release/render-homebrew.sh at release time.
class Selara < Formula
  desc "CLI for Selara, the hotkey-driven LLM writing assistant"
  homepage "https://github.com/snowopsdev/selara"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/snowopsdev/selara/releases/download/v#{version}/selara-#{version}-macos-arm64.tar.gz"
      sha256 "706f9dfe9766ec0632bfb75e80787fd67c9796575d91d1e46b232f9745840cce"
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
