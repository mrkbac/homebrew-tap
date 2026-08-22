cask "tinytaskbar" do
  version "1.3.0"
  sha256 "d416955074e579786e1e8362de657d76b2fb21c218950a4067824a5b01d90971"

  url "https://github.com/mrkbac/tinytaskbar/releases/download/v#{version}/TinyTaskbar-#{version}.dmg",
      verified: "github.com/mrkbac/tinytaskbar/"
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
