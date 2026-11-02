cask "clawde" do
  version "2.0.8"
  sha256 "0cd4f383a858ac6cbb208df1929af7b2958514cd63e3915dd8e5252e45a405f7"

  url "https://github.com/burakCokyildirim/clawde/releases/download/v#{version}/Clawde-#{version}.zip"
  name "Clawde"
  desc "Desktop pet and menu bar list for Claude Code sessions"
  homepage "https://github.com/burakCokyildirim/clawde"

  livecheck do
    url "https://burakcokyildirim.github.io/clawde/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Clawde.app"

  uninstall quit: "com.burakcokyildirim.clawde"

  zap trash: [
    "~/Library/Application Scripts/com.burakcokyildirim.clawde.widget",
    "~/Library/Application Scripts/TXQN7T6NNQ.com.burakcokyildirim.clawde",
    "~/Library/Caches/com.burakcokyildirim.clawde",
    "~/Library/Containers/com.burakcokyildirim.clawde.widget",
    "~/Library/Group Containers/TXQN7T6NNQ.com.burakcokyildirim.clawde",
    "~/Library/HTTPStorages/com.burakcokyildirim.clawde",
    "~/Library/Preferences/com.burakcokyildirim.clawde.plist",
  ]
end
