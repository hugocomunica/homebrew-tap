cask "activity-switchboard" do
  version "1.3.1"
  sha256 "85df6c47f28046cd74f2b9c95577493827f6e7d76cb6d533a253d84e14b05551"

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
