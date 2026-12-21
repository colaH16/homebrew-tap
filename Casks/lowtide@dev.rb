cask "lowtide@dev" do
  version "1.4.0,8"
  sha256 "80d4aa785e5702c294bf8b7bea7088e4067af6c159d84bfe00bf8fa00ee9af60"

  url "https://github.com/colaH16/LowTide/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/LowTide-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "LowTide Dev"
  desc "Development build of the menu bar app for network and battery rules"
  homepage "https://github.com/colaH16/LowTide"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  conflicts_with cask: "lowtide"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LowTide.app"

  uninstall quit: "dev.cola16.LowTide"

  # Both channels share preferences. Do not remove them when switching.
  caveats <<~EOS
    This development build shares the app location and settings with lowtide.
    Quit LowTide and uninstall the other channel without --zap before switching.
  EOS
end
