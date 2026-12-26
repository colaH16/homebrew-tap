cask "tile-launcher@dev" do
  version "2.3.2,88"
  sha256 "2fc5660cd7eb1f5b1e4362f497c552474970ad91a605c0779eb07c84e9b9e2bf"

  # Immutable dev-builds commit; previous builds remain available.
  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/3b6df5d2591917e1a072fdf4fdaa2684d6a02736/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
    Developer ID signed 2.3.2 (88) test build; not yet Apple notarized.
    macOS may require Privacy & Security > Open Anyway on first launch.
    Tests registered-app switching to an existing window on another desktop.
    Diagnostic features are excluded from this public build.
    Shares settings and the app location with tile-launcher.
    Switch channels with brew uninstall, without --zap.
  EOS
end
