cask "work-recorder" do
  version "1.0.0"
  sha256 "8f363aa373c22020cecbf6aac0958640a74b88ae747257c704fb2c9be053e22b"

  url "https://github.com/nick353/work-recorder/releases/download/v#{version}/Work-Recorder-#{version}-universal.dmg"
  name "Work Recorder"
  desc "1-click macOS edge notch for <5MB screen clips & BlackHole-free meeting audio to Cmd+V"
  homepage "https://github.com/nick353/work-recorder"

  depends_on macos: ">= :ventura"
  depends_on formula: "ffmpeg"

  app "Work Recorder.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Work Recorder.app"], sudo: false
  end

  zap trash: [
    "~/.config/work-recorder",
    "~/Library/Preferences/com.nick353.work-recorder.plist",
  ]
end
