cask "tom" do
  version "0.8"
  sha256 "2fdc1ca7704560a23e9364f7ee484ebe046a347e559e36af7bcbf3de2d8253d3"

  # The DMG name carries the app's build number (+8), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+8.dmg"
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
