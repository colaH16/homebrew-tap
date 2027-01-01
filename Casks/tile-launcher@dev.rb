cask "tile-launcher@dev" do
  version "2.5.0,99"
  sha256 "8d58a995ad8849480e240f732cef21bf49dacc1c7bd1001d210b49e943f9147e"

  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/368668ed3c9118f517330df9bdaf92e9595b6196/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
  name "Tile Launcher Dev"
  desc "Development test build of the Option-key tile overlay launcher"
  homepage "https://github.com/colaH16/tile-launcher"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  conflicts_with cask: "tile-launcher"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tile Launcher.app"

  uninstall quit: "dev.cola16.TileLauncher"

  # Shares the stable app's settings; intentionally no zap stanza.
  caveats <<~EOS
    This Developer ID signed trial build is not notarized.
    The optional tablet remote requires per-device approval on the Mac.
    Approved tablets can launch apps in all profiles, including future additions.
    Existing app approvals also allow viewing recent window titles and switching windows.
    Previously approved tablets can now run menus in the active app, including delete, send, or quit.
    Revoke access on the Mac before upgrading if you do not want to grant this control.
    Reload the tablet web app after upgrading.
    Check the certificate fingerprint before trusting the local root on a tablet.
    Both channels share the app location and settings.
    To switch channels, uninstall without --zap.
  EOS
end
