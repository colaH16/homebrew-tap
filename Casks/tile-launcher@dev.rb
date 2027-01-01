cask "tile-launcher@dev" do
  version "2.5.0,94"
  sha256 "85a1e41dbd4376c7d07e9aa43187e432d3772b4d5fc39a46af2dd52ff091589c"

  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/8d4e74d4d460d2e1baa7b7ac49ac08f6b97845e3/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
