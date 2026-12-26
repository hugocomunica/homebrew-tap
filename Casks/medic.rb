cask "medic" do
  version "0.9"
  sha256 "c02544506982efd492511b67bba668086263a377d9b4518dd0ff6cad0f562ee5"

  url "https://github.com/hugocomunica/botiquin/releases/download/v#{version}-beta/Medic-#{version}.dmg"
  name "Medic"
  name "Botiquín"
  desc "Checks, explains and fixes common system problems"
  homepage "https://github.com/hugocomunica/botiquin"

  depends_on macos: :monterey

  app "Botiquin.app"

  uninstall quit: "app.botiquin"

  zap launchctl: "app.botiquin.reminder",
      trash:     [
        "~/Library/Application Support/Botiquin",
        "~/Library/LaunchAgents/app.botiquin.reminder.plist",
        "~/Library/Preferences/app.botiquin.plist",
      ]

  caveats <<~EOS
    This is a beta. The app is not notarized by Apple, so macOS blocks it the
    first time. Open it once, then go to System Settings > Privacy & Security
    and click "Open Anyway". On macOS 12 it is in System Preferences >
    Security & Privacy > General.
  EOS
end
