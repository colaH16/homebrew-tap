cask "coladeck@dev" do
  version "0.15.0,20"
  sha256 "24aa430ae1ab29f072792354d03e567787e2f9f842cccaf11dd1fd10e286ca26"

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
