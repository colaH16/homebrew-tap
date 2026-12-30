cask "coladeck@dev" do
  version "0.23.0,31"
  sha256 "9358919183e08a0951ef83c035feefef76f26cd115c0b41fbf15c7330a35fc9c"

  url "https://github.com/colaH16/ColaDeck/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/ColaDeck-#{version.csv.first}-dev.#{version.csv.second}-arm64.zip"
  name "ColaDeck Dev"
  desc "Menu bar app for Stream Deck MK.2 and Ulanzi D200"
  homepage "https://github.com/colaH16/ColaDeck"

  livecheck do
    skip "Development builds are updated explicitly in this tap"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ColaDeck.app"

  uninstall quit: "com.github.colaH16.ColaDeck"
end
