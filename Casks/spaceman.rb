cask "spaceman" do
  version "2.1.1"
  sha256 "75a2086bb1eaa9bdb974c6c2605f7db74867646648d34c0e3e212180487f5b7d"

  # The zip press uploads, named by [package] name in spaceman's
  # .press.toml.
  url "https://github.com/leeovery/spaceman/releases/download/v#{version}/Spaceman-#{version}.zip"
  name "Spaceman"
  desc "Spaces in the menu bar, named in Mission Control"
  homepage "https://github.com/leeovery/spaceman"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Spaceman.app"

  uninstall quit: "com.leeovery.Spaceman"

  zap trash: [
    "~/Library/Caches/com.leeovery.Spaceman",
    "~/Library/HTTPStorages/com.leeovery.Spaceman",
    "~/Library/Preferences/com.leeovery.Spaceman.plist",
    "~/Library/Saved Application State/com.leeovery.Spaceman.savedState",
  ]
end
