cask "tile-launcher@dev" do
  version "2.4.1,92"
  sha256 "8d4927b52b50ad3172132f75d894a986b5b22e89a990c49d128e337454a76589"

  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/f0bd4fcfb02dc8391d45df7bf6bf341dca478e6e/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
