cask "coladeck" do
  version "0.24.0,32"
  sha256 "791a9aa7374b10957919b89d616a1481c125a4c1e56d70886930c880bc257f7c"

  url "https://github.com/colaH16/ColaDeck/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/ColaDeck-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "ColaDeck"
  desc "Preview of the menu bar app for Stream Deck MK.2 and Ulanzi D200"
  homepage "https://github.com/colaH16/ColaDeck"

  livecheck do
    skip "Preview builds are selected explicitly until the first stable release"
  end

  conflicts_with cask: "coladeck@dev"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ColaDeck.app"
  binary "#{appdir}/ColaDeck.app/Contents/MacOS/ColaDeck", target: "coladeck"

  uninstall quit: "com.github.colaH16.ColaDeck"

  caveats <<~EOS
    This installs the ColaDeck preview. The stable release is pending hardware testing.
    If you already use coladeck@dev, keep it installed instead of installing both.
  EOS
end
