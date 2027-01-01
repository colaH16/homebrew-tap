cask "tile-launcher@dev" do
  version "2.5.0,95"
  sha256 "2035d65bd9a21c27f8aad714ff6d7c198698f359d5b26c767887571a36ad80e5"

  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/d04a102a61b23e30cc1a0727048affa4fa2bc528/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
    Check the certificate fingerprint before trusting the local root on a tablet.
    Both channels share the app location and settings.
    To switch channels, uninstall without --zap.
  EOS
end
