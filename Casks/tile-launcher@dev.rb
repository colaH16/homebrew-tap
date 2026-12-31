cask "tile-launcher@dev" do
  version "2.4.1,91"
  sha256 "516c35455e7728f8ea8d8158a260af599afeb8090db4fe9bfaa06416d06ac5e8"

  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/de98120e25bf223bab58e827ac864a92fe9d126d/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
    This Developer ID signed diagnostic build is not notarized.
    Enable menu diagnostics in Settings > General for up to 30 minutes.
    Both channels share the app location and settings.
    To switch channels, uninstall without --zap.
  EOS
end
