cask "work-recorder" do
  version "1.1.0"
  sha256 "9dda96d723a2b8bfe03c2d4eed724e0d18d75df1face7e8238f0b8c074cdc56b"

  url "https://github.com/nick353/work-recorder/releases/download/v#{version}/Work-Recorder-#{version}-universal.dmg"
  name "Work Recorder"
  desc "Zero-dependency macOS screen-edge recorder (<5MB MP4, meeting audio, Cmd+V & MCP server)"
  homepage "https://nick353.github.io/work-recorder/"

  depends_on macos: ">= :ventura"

  app "Work Recorder.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Work Recorder.app"], sudo: false
  end

  zap trash: [
    "~/.config/work-recorder",
    "~/Library/Preferences/com.nick353.work-recorder.plist",
  ]
end
