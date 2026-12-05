cask "tom" do
  version "0.1.1"
  sha256 "e0de01c905f26faca02f2b8a1e702ef3a25877e3e10e0962dc3440d6b45295e5"

  # The DMG name carries the app's build number (+2), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+2.dmg"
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
