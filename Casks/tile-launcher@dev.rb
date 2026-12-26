cask "tile-launcher@dev" do
  version "2.3.2,88"
  sha256 "e8fee2feff6f5716bfbdc141dd0a1cb7b46f5a79cebc91022d903455b3d1f269"

  # Immutable release asset; the query labels the declared version.
  url "https://api.github.com/repos/colaH16/tile-launcher/releases/assets/946553793?version=#{version.csv.first}",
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
    Same Developer ID signed and Apple notarized 2.3.2 (88) build as stable.
    Diagnostic features are excluded from this public build.
    Shares settings and the app location with tile-launcher.
    If 2.3.2 (88) is already installed, reinstall this cask to get the notarized build.
    Switch channels with brew uninstall, without --zap.
  EOS
end
