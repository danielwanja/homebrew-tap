cask "bugsitter" do
  version "0.7.2"
  sha256 "a0c1a1b06a8266e93c7c141e9eacf07dc1e5ea15cbcefffd4af19e30cc5a17b5"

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
