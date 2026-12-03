cask "work-recorder" do
  version "1.2.1"
  sha256 "7b599b9e7cbce98730a1b00bd02cb80bcad4233f0a836e0ff507521dd7ce2868"

  url "https://github.com/nick353/work-recorder/releases/download/v#{version}/Work-Recorder-#{version}-universal.dmg"
  name "Work Recorder"
  desc "Zero-dependency macOS screen-edge recorder (<5MB MP4, meeting audio, Cmd+V & MCP server)"
  homepage "https://nick353.github.io/work-recorder/"

  depends_on macos: ">= :ventura"

  app "Work Recorder.app"

  zap trash: [
    "~/.config/work-recorder",
    "~/Library/Preferences/com.nick353.work-recorder.plist",
  ]
end
