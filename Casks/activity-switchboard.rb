cask "activity-switchboard" do
  version "1.1.0"
  sha256 "883aed466bf8a888a3103aa2a97cb464d45d0738ab2ec9d633ff5590cd87a58d"

  url "https://github.com/hugocomunica/activity-switchboard/releases/download/v#{version}/ActivitySwitchboard-#{version}.dmg"
  name "Activity Switchboard"
  desc "Light menu bar system monitor with fan control"
  homepage "https://github.com/hugocomunica/activity-switchboard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Activity Switchboard.app"

  uninstall quit: "app.activityswitchboard"

  # Only present if the fan was ever set to Manual.
  zap launchctl: "app.activityswitchboard.fan",
      delete:    [
        "/Library/LaunchDaemons/app.activityswitchboard.fan.plist",
        "/Library/PrivilegedHelperTools/app.activityswitchboard.fan",
      ]

  caveats <<~EOS
    The app is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security and
    click "Open Anyway".
  EOS
end
