cask "lowtide" do
  version "1.1.0"
  sha256 "c3457fe61a68e2a6f9e5cb4618253878afa78f44fd9f852ba3046ffffffbd995"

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
