cask "coladeck" do
  version "0.28.0,36"
  sha256 "39af6174795f0c4705843d89b5edd61b02a0522b7b004ee43f969553820be327"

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
