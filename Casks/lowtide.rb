cask "lowtide" do
  version "1.1.1"
  sha256 "bef01f4644c1f1abdefc4c1dac0878ef572df49afd0bec9f4e20b02d2748788b"

  url "https://github.com/colaH16/LowTide/releases/download/v#{version}/LowTide-#{version}-arm64.zip"
  name "LowTide"
  desc "Menu bar app that quits chosen apps and Time Machine backups on limited networks"
  homepage "https://github.com/colaH16/LowTide"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LowTide.app"

  uninstall quit: "dev.cola16.LowTide"

  zap trash: "~/Library/Preferences/dev.cola16.LowTide.plist"
end
