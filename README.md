# colaH16/homebrew-tap

Personal Homebrew tap.

```sh
brew tap colah16/tap
```

## Formulae

| Formula | Description |
|---|---|
| `uxplay` | [UxPlay](https://github.com/FDH2/UxPlay) AirPlay server from the [colaH16/UxPlay](https://github.com/colaH16/UxPlay) fork. Bottle for Apple Silicon, macOS 27+; builds from source elsewhere. `brew services` runs it as an audio-only receiver next to the built-in macOS AirPlay Receiver. |

### uxplay

```sh
brew install colah16/tap/uxplay
brew services restart colah16/tap/uxplay
```

The service shows up on iPhone/iPad as "*Computer Name* 오디오". Pick it as the
audio output: video stays on the device and sound plays on the Mac, in sync,
with about 1 s of start delay (classic AirPlay receivers such as shairport-sync
on macOS take about 2 s).

Options live in `$(brew --prefix)/etc/uxplayrc`, written on first install and
never overwritten by upgrades:

| Option | Why |
|---|---|
| `vs 0` | No video window: audio only. |
| `async` | Delays audio to match the sender's video delay, so lips stay in sync. |
| `p 7200` | Fixed ports 7200–7202; the built-in receiver holds 5000/7000. |
| `m 02:…` | Device ID derived from this Mac's hardware UUID, never the built-in receiver's. |

macOS asks twice after install (and again after upgrades); choose Allow both times:

- **Firewall**: may `uxplay` accept incoming connections.
- **Local Network**, on the first AirPlay connection: `brew services` runs uxplay as a
  launchd agent, which macOS keeps off the local network until allowed
  ([TN3179](https://developer.apple.com/documentation/technotes/tn3179-understanding-local-network-privacy)).
  Without it the AirPlay timing exchange fails (`raop_ntp ... No route to host` in
  `$(brew --prefix)/var/log/uxplay.log`) and audio drifts out of sync. Reconnect
  after allowing; the setting lives in System Settings › Privacy & Security › Local Network.
  The formula embeds an Info.plist in the executable so macOS can ask.

Source and bottle: the fork is upstream UxPlay 1.73.7 plus one `-async` fix (a clock
offset guessed before NTP synced made audio play ahead of the video), described in its
[FORK.md](https://github.com/colaH16/UxPlay/blob/v1.73.7-cola.1/FORK.md). The bottle and
the sources of its statically linked libraries (libplist, OpenSSL) are attached to the
fork's [release](https://github.com/colaH16/UxPlay/releases/tag/v1.73.7-cola.1).

## Casks

| Cask | Description |
|---|---|
| `micharbor@dev` | [MicHarbor](https://github.com/colaH16/MicHarbor/releases/tag/v0.1.0-dev.4) — Notarized virtual microphone with a separately installed HAL driver. Apple silicon, macOS 14+. |
| `audioguard@dev` | [AudioGuard](https://github.com/colaH16/AudioGuard/releases/tag/v0.1.0-dev.6) — Notarized Core Audio monitor with a separately installed recovery helper. Apple silicon, macOS 14+. |
| `coladeck` | [ColaDeck preview](https://github.com/colaH16/ColaDeck/releases/tag/v0.28.0-dev.36) for Stream Deck MK.2 and Ulanzi D200. Apple Silicon, macOS 14+. |
| `coladeck@dev` | Development channel for ColaDeck. Both casks install the same app and command, so choose one. |
| `framerelay` | [FrameRelay](https://github.com/colaH16/FrameRelay/releases/tag/v0.1.0-dev.4) — Stable channel for the OBS receiver, currently using pre-release build 4. Apple silicon, macOS 27.3+, OBS 33. |
| `framerelay@dev` | [FrameRelay](https://github.com/colaH16/FrameRelay/releases/tag/v0.1.16-dev.21) — Notarized development build 21 of the OBS receiver for Windows HDR video and surround audio. Apple silicon, macOS 27.3+, OBS 33. |
| `lowtide` | [LowTide](https://github.com/colaH16/LowTide) — Quits chosen apps (Google Drive, OneDrive, …) on Low Data Mode, hotspots or battery. Notarized release from GitHub. Apple Silicon, macOS 13+. |
| `obs-dock-group` | [OBS Dock Group](https://github.com/colaH16/obs-dock-group/releases/tag/v0.1.0) — Notarized 0.1.0 build 4 for Apple Silicon, OBS 33.1.0-beta1 and Qt 6.11.1. |
| `obs-dock-group@dev` | [OBS Dock Group](https://github.com/colaH16/obs-dock-group/releases/tag/v0.1.0-dev.4) — Notarized 0.1.0 build 4 for Apple Silicon, OBS 33.1.0-beta1 and Qt 6.11.1. |
| `tile-launcher` | [Tile Launcher](https://github.com/colaH16/tile-launcher) — Option-key tile overlay launcher. Notarized release from GitHub. Apple Silicon, macOS 26+. |
| `tile-launcher@dev` | Signed, unnotarized 2.5.0 (99) tablet remote trial with active app menus and recent windows. Shares settings with stable. |
| `xld` | X Lossless Decoder. Kept here because `homebrew/cask` disabled it on 2026-09-01 (`:fails_gatekeeper_check`). |

### ColaDeck preview

```sh
brew install --cask colah16/tap/coladeck
```

The regular cask currently installs a notarized preview. Hardware testing is still in progress.
[Download the preview ZIP](https://github.com/colaH16/ColaDeck/releases/download/v0.28.0-dev.36/ColaDeck-0.28.0-dev.36-arm64.zip) to install without Homebrew.
If you already use `coladeck@dev`, you can stay on that channel.
Do not install both casks together.

### MicHarbor

```sh
brew install --cask colah16/tap/micharbor@dev
```

The app requires `/Applications` or a subdirectory. Use `--appdir=/Applications/Audio` for a custom location. The cask rejects other locations and symbolic links so the system audio service can access the app for sender verification. Follow the
[driver instructions](https://github.com/colaH16/MicHarbor#installation)
to install or remove the signed system component with administrator approval.
Quit MicHarbor before upgrading. App upgrades leave the driver in place.

### AudioGuard

```sh
brew install --cask colah16/tap/audioguard@dev
```

If Homebrew requires trust, run `brew trust --cask colah16/tap/audioguard@dev`
and retry. Quit AudioGuard before upgrading. Unregister a build 1 helper in
the old app first if you installed one. The app defaults to `~/Applications`
and respects an existing custom app directory other than `/Applications`.

Look for **AudioGuard 0.1.0 (6)** above Quit. In **ChatGPT 대화 연결 설정…**,
choose **연결 테스트** to try a conversation link without saving it or
triggering a recovery. To open AudioGuard at login,
select **로그인 시 실행** in the menu. This is optional and independent of the
helper.

Build 6 also shows a persistent alert for repeated device query timeouts
when automatic recovery is paused or disabled. The build 5 helper already
supports this alert. If you use an older helper, choose **자동 복구 도우미 업데이트…**
to enable larger diagnostic copies (up to 50,000 lines and 8 MiB).
App-only upgrades leave the installed helper unchanged. Remove the optional helper in the app menu
before uninstalling the app if you no longer need it.

### FrameRelay

The [stable](Casks/framerelay.rb) and [development](Casks/framerelay@dev.rb)
channels use notarized builds 4 (0.1.0) and 21 (0.1.16), respectively.
Both are GitHub pre-releases. They share one plugin path in the current
user’s OBS installation. Choose one channel.

Quit OBS for first installation, switching, stable updates, removal and upgrades from Build 20 or earlier. If you have a
manual copy of `FrameRelay.plugin`, move it out of
`~/Library/Application Support/obs-studio/plugins/` before the first install.

For a new stable installation, review the cask and run the following commands.
Skip the trust step if Homebrew already trusts the package.

```sh
brew trust --cask colah16/tap/framerelay &&
brew install --cask colah16/tap/framerelay
```

For the development channel, use `framerelay@dev` in both commands.
To switch from development to stable, quit OBS and run the following commands.

```sh
brew trust --cask colah16/tap/framerelay &&
brew fetch --cask colah16/tap/framerelay &&
brew uninstall --cask colah16/tap/framerelay@dev &&
brew install --cask colah16/tap/framerelay
```

To switch back, swap the stable and development cask names in the four commands.
For an existing development installation, run

```sh
brew upgrade --cask framerelay@dev
```

When upgrading **from Build 21 or later**, Homebrew waits while OBS is recording,
paused, streaming, using the replay buffer or virtual camera, or reporting unknown
status. Close OBS manually if needed. Keep outputs stopped between the idle check
and completion. Homebrew requests normal quit, waits for exit and attempts to
reopen OBS after success only if its quit succeeded. The checks also run on
uninstall and reinstall. If the upgrade fails, check the rollback result before
starting OBS again.

For stable updates, use `brew upgrade --cask colah16/tap/framerelay`.
Restart OBS and check the build in FrameRelay source properties. The development
plugin labels the two versions **Windows Sender** and **macOS OBS Plugin**.
[Windows sender build 10](https://github.com/colaH16/FrameRelay/releases/download/v0.1.5-dev.10/FrameRelay.exe)
streams to either channel. To pair receiver diagnostics with a sender trace,
use [Windows sender build 18](https://github.com/colaH16/FrameRelay/actions/runs/51314131013)
with `--profile`. In the active Build 21 source, click **Start receiver diagnostics (5 min)**.
Build 20 and later sample the longest receive call on about one in eight video frames.
After **Saved**, look in `~/Library/Logs/FrameRelay/` for the local TSV file.

Build 21 starts in **Inline**. To try the separate delivery worker, select
**Switch to Split and reconnect** between recordings. Both mode buttons
interrupt picture and sound immediately. Restarting OBS restores Inline.

With both ends on build 10 or later, use **Edit Windows settings**
and **Save and apply to Windows** to change format selection, target FPS and app
capture for fullscreen and borderless windows. **Capture mode** shows the actual
source. Turning app capture off or returning to ordinary windows shares the
entire primary desktop, including overlays and notifications. Mbps only selects
the format. Actual traffic can exceed it. **Save and listen** on Windows grants
the allowed address access to device names and these settings, including on
startup with saved addresses.
Use a trusted, isolated LAN. Traffic is unencrypted.

### OBS Dock Group

Quit OBS before the first installation. Move any manually installed
`OBSDockWindow.plugin` out of the user plug-in directory first.

```sh
brew install --cask colah16/tap/obs-dock-group
```

Unlock docks and choose **Tools → 독 모으기…**. Move the grouped docks to
another display and keep the editable preview in the OBS main window.
Build 4 restores the group on launch, even after closing it or locking docks.
Missing docks are skipped until the next launch. **Tools → 독 모으기 해제**
turns off automatic reopening while keeping your layout for later use.
Test before streaming.

Already using the development cask? Stay on that channel with
`brew upgrade --cask obs-dock-group@dev`. Both channels currently ship the
same notarized build 4. New builds arrive on the development channel first.

To switch from the development cask, quit OBS, then run both commands.
The two channels share one plug-in path. Open the group once after build 3.

```sh
brew uninstall --cask obs-dock-group@dev
brew install --cask colah16/tap/obs-dock-group
```

For later stable builds, use `brew upgrade --cask obs-dock-group` or `brew upgrade`.
The cask waits for OBS outputs to stop, requests a normal quit at most once,
and waits for manual closure if necessary. Use `--no-quit` to close OBS yourself.
If OBS was open at the start, a successful upgrade can reopen it by bundle ID,
even after manual closure. Launch arguments are not preserved and macOS may
select another copy. See the [project README](https://github.com/colaH16/obs-dock-group)
for output limitations, recovery and removal.

### tile-launcher@dev

Tile Launcher 2.5.0 (99) is a Developer ID signed, unnotarized trial.
The tablet remote is off by default. Use Settings → General or right-click the menu bar icon.
Reload the tablet web app after upgrading to see the active app’s menu tiles.
App access requires separate approval on the Mac for each trusted tablet.
Approved tablets can launch registered apps across all profiles, including future additions.
**Previously approved tablets also receive window titles and can switch windows.**
Titles may contain document names or email subjects. Revoke app access before upgrading to stop sharing.
**Existing approval now also allows running menu commands in the active Mac app.**
A single tap may delete, send, or quit. Revoke access before upgrading if needed.
Folders and Trash are outside this trial.
Read the [setup and certificate removal guide](https://github.com/colaH16/homebrew-tap/blob/368668ed3c9118f517330df9bdaf92e9595b6196/tile-launcher/2.5.0-99/test-guide.md)
before installing a local root certificate on your tablet.
The stable channel stays on [2.4.0 (90)](https://github.com/colaH16/tile-launcher/releases/tag/v2.4.0).

Quit Tile Launcher, then run

    brew update
    brew upgrade --cask colah16/tap/tile-launcher@dev

Reopen the app from its usual location. Both channels share the same settings.
If switching channels, uninstall the current cask without `--zap`.

### xld

The cask downloads the **official, unmodified** upstream DMG from SourceForge (pinned by `sha256`).
Nothing is rebuilt or redistributed here.

The upstream app is not notarized, so a `postflight` step removes the
`com.apple.quarantine` attribute after install. Gatekeeper's malware scan is
skipped for this app — install it only if you trust the upstream build.

```sh
brew install --cask colah16/tap/xld
# or into a custom folder
brew install --cask --appdir="$HOME/Applications/Media Pro" colah16/tap/xld
```

`auto_updates true`: updates are handled by XLD's built-in Sparkle updater,
so `brew upgrade` skips it unless `--greedy` is used.

## License

Cask definitions are derived from [Homebrew/homebrew-cask](https://github.com/Homebrew/homebrew-cask)
and distributed under the BSD 2-Clause License. See [LICENSE](LICENSE).
The applications installed by these casks are subject to their own licenses.
The `uxplay` formula is this tap's own (BSD 2-Clause). The software it installs, UxPlay
and the colaH16 fork's change, is GPL-3.0-or-later; its bottle also contains libplist
(LGPL-2.1-or-later) and OpenSSL libcrypto (Apache-2.0), whose license texts are installed
to `share/doc/uxplay/`.
