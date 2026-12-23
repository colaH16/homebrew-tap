cask "audioguard@dev" do
  version "0.1.0,1"
  sha256 "6686857941044d9b104f2042fe55b7f04e22ff1eb06e5a06c484fc1154ac640a"

  url "https://github.com/colaH16/AudioGuard/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/AudioGuard-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "AudioGuard Dev"
  desc "Menu bar monitor for unresponsive Core Audio device queries"
  homepage "https://github.com/colaH16/AudioGuard"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AudioGuard.app"

  uninstall quit: "app.cola16.AudioGuard"

  caveats <<~EOS
    This development cask is for monitoring only. Automatic recovery
    requires a separate root-owned installation and helper approval.
    If you have a managed installation, unregister the helper in AudioGuard
    and remove that installation before switching to this cask.
  EOS
end
