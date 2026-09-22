cask "tinytaskbar" do
  version "1.4.2"
  sha256 "28d69cb5d0fb29167183a688cd7d5d905318e78054108f3b7464149ce7da1e49"

  url "https://github.com/mrkbac/tinytaskbar/releases/download/v#{version}/TinyTaskbar-#{version}.dmg"
  name "TinyTaskbar"
  desc "Native window-first taskbar"
  homepage "https://github.com/mrkbac/tinytaskbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "TinyTaskbar.app"

  uninstall quit: "com.tinytaskbar.TinyTaskbar"

  caveats do
    unsigned_accessibility
  end
end
