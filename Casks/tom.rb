cask "tom" do
  version "0.5"
  sha256 "593e44bacd994a76b666e9e6cdd2060290e3e0881a58c507703745493777c5ce"

  # The DMG name carries the app's build number (+5), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+5.dmg"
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
