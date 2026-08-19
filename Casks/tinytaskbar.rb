cask "tinytaskbar" do
  version "1.1.0"
  sha256 "5fdc9a7f4050b57fd7a90537de02aa4babde3aeed9f5da62e37098b5a2c6153d"

  url "https://github.com/mrkbac/tinytaskbar/releases/download/v#{version}/TinyTaskbar-#{version}.dmg",
      verified: "github.com/mrkbac/tinytaskbar/"
  name "TinyTaskbar"
  desc "Native window-first taskbar for macOS"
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
