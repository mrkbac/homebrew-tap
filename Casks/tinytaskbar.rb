cask "tinytaskbar" do
  version "1.4.1"
  sha256 "b6baeb57f4901322affd963eb76ca9f072aba19f3a7c497d7846de011b08a179"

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
