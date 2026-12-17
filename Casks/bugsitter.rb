cask "bugsitter" do
  version "3.0.0"
  sha256 "44e67eb86b6f91af5ff7315a64d17e217632fb1334bc8decc059505c5954b6c2"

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
