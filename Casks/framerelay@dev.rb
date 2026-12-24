cask "framerelay@dev" do
  version "0.1.17,22"
  sha256 "144deb9bc84da2488da0bfbaa395da4746050534fdebb96b77283a3354c28c95"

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

  uninstall early_script: { executable: "FrameRelayUpgrade.app/Contents/MacOS/FrameRelayUpgrade", args: ["wait"] },
            quit:         "com.obsproject.obs-studio",
            script:       { executable: "FrameRelayUpgrade.app/Contents/MacOS/FrameRelayUpgrade", args: ["verify"] }

  caveats <<~EOS
    Requires OBS Studio 33 for Apple silicon and macOS 27.3 or later.
    Quit OBS before first install or upgrading from Build 20 or earlier.
    Upgrades from Build 21 wait for OBS outputs to stop. Keep outputs
    stopped until the upgrade finishes. Close OBS if status is unknown.
    Move any manually installed FrameRelay.plugin outside the OBS plugins
    directory before first install.
    To switch from framerelay, uninstall it first.
    Restart OBS and check the build in FrameRelay source properties.
  EOS
end
