cask "tom" do
  version "0.7"
  sha256 "345db956fad3c67ff12c8f55d6bfdbd813d6eb9b7370638949ef511c7d65a640"

  # The DMG name carries the app's build number (+7), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+7.dmg"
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
