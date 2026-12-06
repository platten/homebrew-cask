cask "tom" do
  version "0.2"
  sha256 "6208b3619881b62c436192b5afe42dcc9c4a6378157f7c229c895ba486584b1a"

  # The DMG name carries the app's build number (+3), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+3.dmg"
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
