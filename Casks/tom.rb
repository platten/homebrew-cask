cask "tom" do
  version "0.9.1"
  sha256 "c4b938e935b95ec0b15eb5d5df1d83840a0c9988b0e39b0400c7aff6c1582532"

  # The DMG name carries the app's build number (+10), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+10.dmg"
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
