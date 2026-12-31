cask "coladeck@dev" do
  version "0.26.0,34"
  sha256 "c6edb05571c5bb6e026849bbd337c5f165bbc4faabf24a22f444ba350fd4877d"

  url "https://github.com/colaH16/ColaDeck/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/ColaDeck-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "ColaDeck Dev"
  desc "Menu bar app for Stream Deck MK.2 and Ulanzi D200"
  homepage "https://github.com/colaH16/ColaDeck"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  conflicts_with cask: "coladeck"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ColaDeck.app"
  binary "#{appdir}/ColaDeck.app/Contents/MacOS/ColaDeck", target: "coladeck"

  uninstall quit: "com.github.colaH16.ColaDeck"
end
