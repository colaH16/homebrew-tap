cask "micharbor@dev" do
  version "0.1.0,3"
  sha256 "f0fa6e8264e55b248dcdd68fb3acafbab0eb6cc76e9a5a3d7a822ceecba91da2"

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
    Keep the build 1 driver if installed. For a first installation, use admin access.
    Copy it from MicHarbor.app/Contents/Resources to /Library/Audio/Plug-Ins/HAL.
    Restart the Mac if the device does not appear.
    Quit MicHarbor before upgrading. This cask manages only the app.
    Upgrades and uninstall leave the system driver in place.
  EOS
end
