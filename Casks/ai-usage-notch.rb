cask "ai-usage-notch" do
  version "1.0.0"
  sha256 "c1443b7dc27119fdcd71d9063b63a323d21ce0483a971f17d57cad6cb29e1d18"

  url "https://github.com/nick353/ai-usage-notch/releases/download/v#{version}/AI-Usage-Notch-#{version}-universal.dmg"
  name "AI Usage Notch"
  desc "6px macOS edge notch for Claude, Codex, Gemini, Cursor, Copilot & OpenCode quotas"
  homepage "https://github.com/nick353/ai-usage-notch"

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
