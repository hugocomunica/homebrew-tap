cask "activity-switchboard" do
  version "1.5.0"
  sha256 "bde74a0cfe210aa4b6e75cc68521bc10b8e3c83d6c94885671023f537af0edb6"

  url "https://github.com/hugocomunica/activity-switchboard/releases/download/v#{version}/ActivitySwitchboard-#{version}.dmg"
  name "Activity Switchboard"
  desc "Light menu bar system monitor with fan control"
  homepage "https://github.com/hugocomunica/activity-switchboard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Activity Switchboard.app"

  uninstall quit: "app.activityswitchboard"

  # Only present if the fan was ever set to Manual.
  zap launchctl: "app.activityswitchboard.fan",
      delete:    [
        "/Library/LaunchDaemons/app.activityswitchboard.fan.plist",
        "/Library/PrivilegedHelperTools/app.activityswitchboard.fan",
        "~/Library/LaunchAgents/app.activityswitchboard.login.plist",
      ]

  caveats <<~EOS
    The app is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security and
    click "Open Anyway". On macOS 12 it is in System Preferences >
    Security & Privacy > General.
  EOS
end
