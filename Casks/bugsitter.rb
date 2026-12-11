cask "bugsitter" do
  version "2.0.0"
  sha256 "0234fc7013908f839ff78abf87d332bd1adab151d655ac1aa780f5d4411032cc"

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
