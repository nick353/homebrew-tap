cask "ai-usage-notch" do
  version "1.2.0"
  sha256 "2793da638704f817b5c334deab726865a0770f2cdc41bb2098303597d6fbbd55"

  url "https://github.com/nick353/ai-usage-notch/releases/download/v#{version}/AI-Usage-Notch-#{version}-universal.dmg"
  name "AI Usage Notch"
  desc "MacBook Top Notch & side-edge HUD for Claude, Codex, Gemini, Cursor & Copilot quotas"
  homepage "https://nick353.github.io/ai-usage-notch/"

  depends_on macos: ">= :ventura"

  app "AI Usage Notch.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/AI Usage Notch.app"], sudo: false
  end

  zap trash: [
    "~/.cache/ai-usage-notch",
    "~/.config/ai-usage-notch",
    "~/Library/Preferences/com.nick353.ai-usage-notch.plist",
  ]
end
