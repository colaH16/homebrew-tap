cask "tile-launcher@dev" do
  version "2.4.0,89"
  sha256 "971dccb9aba4fcc10052580ca0fc7e1046548346c56f3e7e721241e67f8bbe69"

  # Immutable dev-builds commit; previous builds remain available.
  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/e34d8afe2c1a0916a3ac951434d3bea812b01334/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
    Developer ID signed 2.4.0 (89) test build. This build is not notarized.
    macOS may require Privacy & Security > Open Anyway on first launch.
    Tests Finder window choices for registered folders and Trash.
    Opening a new window may request permission to control Finder.
    Diagnostic features are excluded from this public build.
    Shares settings and the app location with tile-launcher.
    Switch channels with brew uninstall, without --zap.
  EOS
end
