cask "edmund" do
  version "0.9.0"
  sha256 "a02d7cb3da15a659bfd5b90d1bd7d51292323070f58d2faff29cbe7787dee9a2"

  url "https://github.com/I7T5/Edmund/releases/download/v#{version}/Edmund-#{version}.dmg"
  name "Edmund"
  desc "Native Markdown editor with live preview"
  homepage "https://github.com/I7T5/Edmund"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Edmund.app"

  zap trash: [
    "~/Library/Application Scripts/com.i7t5.edmund",
    "~/Library/Application Scripts/com.i7t5.edmund.quicklook",
    "~/Library/Application Support/Edmund",
    "~/Library/Caches/com.i7t5.edmund",
    "~/Library/Containers/com.i7t5.edmund",
    "~/Library/Containers/com.i7t5.edmund.quicklook",
    "~/Library/HTTPStorages/com.i7t5.edmund",
    "~/Library/HTTPStorages/com.i7t5.edmund.binarycookies",
    "~/Library/Preferences/com.i7t5.edmund.plist",
    "~/Library/Saved Application State/com.i7t5.edmund.savedState",
    "~/Library/WebKit/com.i7t5.edmund",
  ]

  caveats <<~EOS
    Edmund is not notarized, so macOS blocks the first launch.
    Allow it in System Settings → Privacy & Security → Open Anyway, or run:
      xattr -dr com.apple.quarantine #{appdir}/Edmund.app
  EOS
end
