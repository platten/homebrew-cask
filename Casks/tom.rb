cask "tom" do
  version "0.9"
  sha256 "31eaceeec499e27ef83896fdee72bb43b6ceb5e46da9f481e8a2fee0a3b1dc52"

  # The DMG name carries the app's build number (+9), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+9.dmg"
  name "TOM"
  desc "Local-first 1:1 meeting recorder"
  homepage "https://github.com/platten/tom"

  livecheck do
    url "https://github.com/platten/tom/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "TOM.app"
end
