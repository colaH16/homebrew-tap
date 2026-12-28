cask "tile-launcher@dev" do
  version "2.4.0,90"
  sha256 "43c853b554106f5b4fa5847ecbd9678981aa062529a12ad1dd9212a0639c3002"

  # Immutable dev-builds commit; previous builds remain available.
  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/81a8f99dbfd05e99665d0d482b413b9476798360/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
    Developer ID signed 2.4.0 (90) test build. This build is not notarized.
    macOS may require Privacy & Security > Open Anyway on first launch.
    Tests a Mac-wide Finder window default and per-item overrides.
    Opening a new window may request permission to control Finder.
    Diagnostic features are excluded from this public build.
    Shares settings and the app location with tile-launcher.
    Switch channels with brew uninstall, without --zap.
  EOS
end
