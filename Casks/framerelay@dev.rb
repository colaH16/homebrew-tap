cask "framerelay@dev" do
  version "0.1.39,45"
  sha256 "38894695bed9737e69087e41949f624d707b83b9fd9c19360d8468ef81ac4b58"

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
    Build 45 adds separate audio and video reconnect controls with Windows
    build 45. The sender follows changes to the default playback device.
    Build 37 adds separate desktop and app cursor controls with Windows build 37.
    Build 40 large Split buffers hold up to 36 waiting video frames and 700 ms
    of audio. Memory grows on use, up to a shared 960,000,000 bytes plugin cap.
    The default TCP port is 42110. Match the port in Windows and OBS.
    With Windows build 35 or earlier, select 52110 in OBS if available on Windows.
    Restart OBS and check the build in FrameRelay source properties.
  EOS
end
