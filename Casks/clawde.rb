cask "clawde" do
  version "2.0.10"
  sha256 "1ad4906d58a7d15a6e7396c9c5cc27559b65630f019eccb3b4e660b2b6af8c59"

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
