cask "zipexplorer" do
  version "1.0.1"
  sha256 "d10f65318fff7bbbc76dcd5b62f39942c7cbdfacc379fe9c570c6c4e6588fcb1"

  url "https://github.com/OpenStruct/zipExplorer/releases/download/v#{version}/zipExplorer.dmg"
  name "zipExplorer"
  desc "Open password-protected zips (AES), 7z, RAR and tar.gz; create encrypted zips"
  homepage "https://openstruct.github.io/zipExplorer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "zipExplorer.app"

  zap trash: [
    "~/Library/Caches/com.cradx.zipexplorer",
    "~/Library/HTTPStorages/com.cradx.zipexplorer",
    "~/Library/Preferences/com.cradx.zipexplorer.plist",
  ]
end
