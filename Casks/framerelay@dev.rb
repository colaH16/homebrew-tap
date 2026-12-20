cask "framerelay@dev" do
  version "0.1.2,7"
  sha256 "259a8975e5c2dca61a11e5a5a8867bbc8ac1418768e2843dbec7cf29ccd65733"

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
