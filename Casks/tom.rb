cask "tom" do
  version "0.4"
  sha256 "e2694678b306a9698f154c88ef3f96769efed10e9e48b2ab3d4771bf0c9e4d89"

  # The DMG name carries the app's build number (+4), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+4.dmg"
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
