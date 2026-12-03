cask "ai-usage-notch" do
  version "1.2.1"
  sha256 "19c7658038f8b2b2229dbbdafcdf786e504a538bf08a94db12f639d294cf5c09"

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
