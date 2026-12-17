cask "tom" do
  version "0.10"
  sha256 "7f38a5ba9313d7abb49ace8497468e27ff56dac88ca2448718130089f676ed69"

  # The DMG name carries the app's build number (+11), which is not part of
  # #{version} — it is literal, and this file is regenerated per release.
  url "https://github.com/platten/tom/releases/download/v#{version}/tom-#{version}+11.dmg"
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
