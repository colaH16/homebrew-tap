cask "lowtide" do
  version "1.3.0"
  sha256 "73748b3c04174019bcd1a8c96a5753ae8bde56dd6eee55b475f0259b320827b7"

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
