cask "tinytaskbar" do
  version "1.4.0"
  sha256 "4b8e849f3ef05e625dc29a08ff565dad5ee1b158fe9724b83f08347ef1545377"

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
