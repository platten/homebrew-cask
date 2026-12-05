cask "tom" do
  version "0.1.1"
  desc "Local-first 1:1 meeting recorder"
  homepage "https://github.com/platten/tom"

  url "https://github.com/platten/tom/releases/download/v0.1.1/tom-0.1.1+2.dmg"
  sha256 "e0de01c905f26faca02f2b8a1e702ef3a25877e3e10e0962dc3440d6b45295e5"

  depends_on macos: :tahoe

  app "TOM.app"

  livecheck do
    url "https://github.com/platten/tom/releases/latest"
    strategy :github_latest
  end
end
