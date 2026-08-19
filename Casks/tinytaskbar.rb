cask "tinytaskbar" do
  version "1.2.0"
  sha256 "1845bf1f6722727be9f3ef290bab0f24826d9f4cb1360048e2be8d6ca02d3c7c"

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
