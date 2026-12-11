cask "typepop" do
  version "0.3.0"
  sha256 "6336630b0c9fd97a4a80df1a50e5ab5ec8a19e04f69d7a0c72e70c37362f76c0"

  url "https://github.com/devsehyeon/typepop/releases/download/v#{version}/typepop-#{version}.zip"
  name "TypePop"
  desc "Menu bar app that pops every letter you type next to the cursor"
  homepage "https://github.com/devsehyeon/typepop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "TypePop.app"

  uninstall quit: "dev.devsehyeon.typepop"

  zap trash: [
    "~/Library/Caches/dev.devsehyeon.typepop",
    "~/Library/HTTPStorages/dev.devsehyeon.typepop",
    "~/Library/Preferences/dev.devsehyeon.typepop.plist",
  ]
end
