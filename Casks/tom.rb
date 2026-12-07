cask "tom" do
  version "0.3"
  sha256 "9d3bf96f1378c693977b1d901cffe0b3ce74775ade6d770503930cc6d96e24ce"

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
