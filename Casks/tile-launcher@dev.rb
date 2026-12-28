cask "tile-launcher@dev" do
  version "2.4.0,90"
  sha256 "e56a5cd2e51b51a58eb3e868ba3932075512a709404816f6c731e690271f3976"

  # Immutable release asset; the query labels the declared version.
  url "https://api.github.com/repos/colaH16/tile-launcher/releases/assets/956918706?version=#{version.csv.first}",
      header: ["Accept: application/octet-stream", "X-GitHub-Api-Version: 2022-11-28"]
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
    Both channels use the same notarized Tile Launcher 2.4.0 (90) build.
    If you installed the unnotarized 2.4.0 (90) test build, run
      brew reinstall --cask colah16/tap/tile-launcher@dev
    Both channels share the app location and settings.
    To switch channels, uninstall without --zap.
  EOS
end
