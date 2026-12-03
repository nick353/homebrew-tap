cask "work-recorder" do
  version "1.2.0"
  sha256 "fc97c177ce7f6a2361300468f894d4eacbaae56505012ae44a2b8b507401b986"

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
