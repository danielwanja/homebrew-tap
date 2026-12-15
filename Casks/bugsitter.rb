cask "bugsitter" do
  version "2.6.4"
  sha256 "ba5a50f72ae00243d1b7846e18408a09459635783c71374d8956377be3ec0467"

  url "https://bugsitter.com/download/Bugsitter-#{version}.dmg"
  name "Bugsitter"
  desc "AI QA agents for web apps: plain-English checks run in a real browser"
  homepage "https://bugsitter.com/"

  livecheck do
    url "https://bugsitter.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Bugsitter.app"
  binary "#{appdir}/Bugsitter.app/Contents/Resources/engine/bugsitter"

  zap trash: [
    "~/Library/Application Support/Bugsitter",
    "~/Library/Caches/com.bugsitter.app",
    "~/Library/HTTPStorages/com.bugsitter.app",
    "~/Library/Preferences/com.bugsitter.app.plist",
    "~/Library/Saved Application State/com.bugsitter.app.savedState",
  ]
end
