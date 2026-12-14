# Homebrew cask for the Selara menu-bar app. Rendered by
# scripts/release/render-homebrew.sh at release time; @TOKENS@ are replaced.
cask "selara" do
  version "0.8.0"
  sha256 "519ef2df8312cb771d4a3c96deaef0d9a9c830a3d2ecda61506f1e027e889328"

  url "https://github.com/snowopsdev/selara/releases/download/v#{version}/Selara-#{version}-macos-arm64.dmg"
  name "Selara"
  desc "Select text anywhere, press a hotkey, rewrite it with the LLM of your choice"
  homepage "https://github.com/snowopsdev/selara"

  depends_on macos: ">= :big_sur"
  depends_on arch: :arm64

  app "Selara.app"

  zap trash: [
    "~/.config/selara",
  ]

  caveats <<~EOS
    Selara reads the current selection through Accessibility. After the first
    launch, enable Selara under System Settings > Privacy & Security > Accessibility.
    
  EOS
end
