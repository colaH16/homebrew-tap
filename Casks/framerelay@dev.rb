cask "framerelay@dev" do
  version "0.1.3,8"
  sha256 "ed22b466e69ea8cc0e131878027ee2d4caafd18b92d65a19a1a368f39d821aee"

  url "https://github.com/colaH16/FrameRelay/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/FrameRelay-#{version.csv.first}-dev.#{version.csv.second}-macOS-arm64.zip"
  name "FrameRelay Dev"
  desc "OBS Studio input plugin for HDR video and surround audio from Windows"
  homepage "https://github.com/colaH16/FrameRelay"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  conflicts_with cask: "framerelay"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  artifact "FrameRelay.plugin", target: "~/Library/Application Support/obs-studio/plugins/FrameRelay.plugin"

  caveats <<~EOS
    Requires OBS Studio 33 for Apple silicon and macOS 27.3 or later.
    Quit OBS before installation or upgrade. Move any manually installed
    FrameRelay.plugin outside the OBS plugins directory before first install.
    To switch from framerelay, uninstall it first.
    Restart OBS and check the build in FrameRelay source properties.
  EOS
end
