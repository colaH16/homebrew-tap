cask "tile-launcher@dev" do
  version "2.5.0,93"
  sha256 "e2f16d7ebd56680acb70e28a8c3a478fbf7220e6946888b11a26ebc2d9c59780"

  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/5e46063fb72d72bb14fdf0ae19a7985a2863aa70/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
    Settings > General includes an optional tablet remote with virtual tiles only.
    Check the certificate fingerprint before trusting the local root on a tablet.
    Both channels share the app location and settings.
    To switch channels, uninstall without --zap.
  EOS
end
