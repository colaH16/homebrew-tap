cask "tile-launcher@dev" do
  version "2.5.0,98"
  sha256 "3ea00746530d977c0bd896d7d9367eea44356a5b37a58fe2e6c4418793279323"

  url "https://raw.githubusercontent.com/colaH16/homebrew-tap/96cc745b7d8b9feb5815ef55b883acc69858e13d/tile-launcher/#{version.csv.first}-#{version.csv.second}/Tile-Launcher-#{version.csv.first}-arm64-unnotarized.zip"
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
    Reload the tablet web app after upgrading.
    Check the certificate fingerprint before trusting the local root on a tablet.
    Both channels share the app location and settings.
    To switch channels, uninstall without --zap.
  EOS
end
