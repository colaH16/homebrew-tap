cask "audioguard@dev" do
  version "0.1.0,4"
  sha256 "7f0ff0bd08aab765b4f2ee958e5a3a441a0ba3011c6daa5e6f719154d85578e6"

  url "https://github.com/colaH16/AudioGuard/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/AudioGuard-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "AudioGuard Dev"
  desc "Menu bar monitor for unresponsive Core Audio device queries"
  homepage "https://github.com/colaH16/AudioGuard"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  if appdir.to_s == "/Applications"
    app "AudioGuard.app", target: "~/Applications/AudioGuard.app"
  else
    app "AudioGuard.app"
  end

  uninstall quit: "app.cola16.AudioGuard"

  caveats <<~EOS
    Quit AudioGuard before upgrading. Open the app after upgrading
    to install, update or remove the optional recovery helper with admin approval.
    Enable launch at login in the app menu if desired.
    Upgrading or removing this cask does not change the system helper.
    Before uninstalling, turn off launch at login and remove any unneeded helper.
    If you registered a build 1 helper, unregister it in build 1 before switching.
  EOS
end
