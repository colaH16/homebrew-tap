cask "tile-launcher" do
  version "2.3.2"
  sha256 "e8fee2feff6f5716bfbdc141dd0a1cb7b46f5a79cebc91022d903455b3d1f269"

  # Immutable release asset; the query labels the declared version.
  url "https://api.github.com/repos/colaH16/tile-launcher/releases/assets/946553793?version=#{version.csv.first}",
      header: ["Accept: application/octet-stream", "X-GitHub-Api-Version: 2022-11-28"]
  name "Tile Launcher"
  desc "Option-key tile overlay for switching windows, launching apps and running menus"
  homepage "https://github.com/colaH16/tile-launcher"

  livecheck do
    url "https://github.com/colaH16/tile-launcher"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tile Launcher.app"

  uninstall quit: "dev.cola16.TileLauncher"

  zap trash: [
    "~/Library/Application Support/dev.cola16.TileLauncher",
    "~/Library/Application Support/TileLauncher",
    "~/Library/Caches/dev.cola16.TileLauncher",
    "~/Library/HTTPStorages/dev.cola16.TileLauncher",
    "~/Library/Preferences/dev.cola16.TileLauncher.plist",
  ]
end
