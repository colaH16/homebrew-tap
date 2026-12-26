cask "micharbor@dev" do
  version "0.1.0,1"
  sha256 "ef4658839a2ffbcff1fb0d8e3512e385deff1ae5f70702e39e9bbefff04dd600"

  url "https://github.com/colaH16/MicHarbor/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/MicHarbor-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "MicHarbor Dev"
  desc "Virtual microphone with Audio Unit effects and input failover"
  homepage "https://github.com/colaH16/MicHarbor"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MicHarbor.app"

  preflight_steps do
    run "/bin/sh", args: ["-c", <<~SH, "micharbor", "{{appdir}}"]
      fail_path() {
        echo "MicHarbor requires --appdir=/Applications or a subdirectory without symlinks." >&2
        exit 1
      }
      case "$1" in
        /*) ;;
        *) fail_path ;;
      esac
      set -f
      IFS=/
      dir=
      for part in $1; do
        case "$part" in
          ""|.) continue ;;
          ..) fail_path ;;
        esac
        if [ -z "$dir" ]; then
          [ "/$part" -ef /Applications ] || fail_path
        fi
        dir="$dir/$part"
        [ ! -L "$dir" ] || fail_path
      done
      [ -n "$dir" ] || fail_path
    SH
  end

  uninstall quit: "app.cola16.MicHarbor"

  caveats <<~EOS
    Use /Applications or a subdirectory without symlinks for --appdir.
    Install the signed MicHarbor.driver separately as an administrator.
    Copy it from MicHarbor.app/Contents/Resources to /Library/Audio/Plug-Ins/HAL.
    Restart the Mac if the device does not appear.
    Quit MicHarbor before upgrading. This cask manages only the app.
    Upgrades and uninstall leave the system driver in place.
  EOS
end
