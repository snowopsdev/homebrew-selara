# Homebrew cask for the Selara menu-bar app. Rendered by
# scripts/release/render-homebrew.sh at release time; @TOKENS@ are replaced.
cask "selara" do
  version "0.8.1"
  sha256 "9be6ad1b5928a48b4152daf9de112b74e479961df9f6b2d3a117ff1f539a1008"

  url "https://github.com/snowopsdev/selara/releases/download/v#{version}/Selara-#{version}-macos-arm64.dmg"
  name "Selara"
  desc "Select text anywhere, press a hotkey, rewrite it with the LLM of your choice"
  homepage "https://github.com/snowopsdev/selara"

  depends_on macos: :big_sur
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
