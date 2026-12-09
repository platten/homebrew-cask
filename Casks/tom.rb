cask "tom" do
  version "0.6"
  sha256 "0a224f937c89e06ecf7930e2d07e02bd75641467d8b1cd608ce170af599ad8af"

  # The DMG name carries the app's build number (+6), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+6.dmg"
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
