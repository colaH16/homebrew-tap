cask "coladeck@dev" do
  version "0.21.2,28"
  sha256 "a20307a1b67b9283c3f86d89452a75e5c18fe34dc37eba876a3645ba74d1f893"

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
