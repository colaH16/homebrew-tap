cask "coladeck@dev" do
  version "0.13.0,18"
  sha256 "ec91d83958b3141682584e7fb5de6aa8ee5f5143f67300fef5d04c33ee7e82a6"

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
