cask "framerelay@dev" do
  version "0.1.1,5"
  sha256 "d7045e10fa280d08abb8d4baa8b7c75016a1a70b7cd809ab126188d0d3a3e31f"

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
