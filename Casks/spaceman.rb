cask "spaceman" do
  version "2.2.0"
  sha256 "7c11e28b7c18220f06e38392c2b7e1ea2045d7bd0f1ba97e1f95fd61a3a840cd"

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
