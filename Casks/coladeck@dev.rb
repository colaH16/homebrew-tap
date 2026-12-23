cask "coladeck@dev" do
  version "0.5.1,7"
  sha256 "f90445c1bb132b36a46ab263142baf74f8c2ba3626def2ad7df9741f36dcfecb"

  url "https://github.com/colaH16/ColaDeck/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/ColaDeck-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "ColaDeck Dev"
  desc "Menu bar app for Stream Deck MK.2 and Home Assistant"
  homepage "https://github.com/colaH16/ColaDeck"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ColaDeck.app"

  uninstall quit: "com.github.colaH16.ColaDeck"
end
