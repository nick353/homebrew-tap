cask "ai-usage-notch" do
  version "1.2.2"
  sha256 "b6fe600872206f6a7d43998741da7169c055920b189f32fe215668cc8687842d"

  url "https://github.com/nick353/ai-usage-notch/releases/download/v#{version}/AI-Usage-Notch-#{version}-universal.dmg"
  name "AI Usage Notch"
  desc "MacBook Top Notch & side-edge HUD for Claude, Codex, Gemini, Cursor & Copilot quotas"
  homepage "https://nick353.github.io/ai-usage-notch/"

  depends_on macos: ">= :ventura"

  app "AI Usage Notch.app"

  zap trash: [
    "~/.cache/ai-usage-notch",
    "~/.config/ai-usage-notch",
    "~/Library/Preferences/com.nick353.ai-usage-notch.plist",
  ]
end
