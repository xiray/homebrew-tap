cask "slot" do
  version "1.8.0"
  sha256 "31f49e1ecdb8eb4381f33a5a992d016ebda782d92db6e4fe2c42d33341554a4f"

  url "https://github.com/xiray/slot/releases/download/v#{version}/Slot-#{version}.zip"
  name "Slot"
  desc "Lightweight macOS text expander with a floating panel of preset text slots"
  homepage "https://github.com/xiray/slot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Slot.app"

  uninstall quit: "com.ray.slot"

  zap trash: [
    "~/Library/Application Support/Slot",
    "~/Library/Preferences/com.ray.slot.plist",
    "~/Library/Caches/com.ray.slot",
    "~/Library/HTTPStorages/com.ray.slot",
    "~/Library/Saved Application State/com.ray.slot.savedState",
  ]

  caveats <<~EOS
    Slot is signed with a local self-signed certificate and is not notarized.
    If macOS blocks the first launch, right-click Slot.app in Finder and choose
    Open, or allow it in System Settings → Privacy & Security.

    Slot needs Accessibility permission to listen for the global shortcut and
    paste text. Grant it in System Settings → Privacy & Security → Accessibility.
  EOS
end
