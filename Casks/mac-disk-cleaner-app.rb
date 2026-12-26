cask "mac-disk-cleaner-app" do
  version "1.1.0"
  sha256 "9df63dccee44eed1161d52542b41ff83a6899b2e3f827536935e177e9ee2746e"

  url "https://github.com/OpenStruct/mac-disk-cleaner/releases/download/v#{version}/Mac-Disk-Cleaner.dmg"
  name "Mac Disk Cleaner"
  desc "Find and safely delete caches, unused apps and other space hogs"
  homepage "https://openstruct.github.io/mac-disk-cleaner/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Mac Disk Cleaner.app"

  zap trash: [
    "~/Library/Application Support/Mac Disk Cleaner",
    "~/Library/Caches/com.cradx.macdiskcleaner",
    "~/Library/HTTPStorages/com.cradx.macdiskcleaner",
    "~/Library/Preferences/com.cradx.macdiskcleaner.plist",
    "~/Library/Saved Application State/com.cradx.macdiskcleaner.savedState",
    "~/Library/WebKit/com.cradx.macdiskcleaner",
  ]
end
