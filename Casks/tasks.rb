cask "tasks" do
  version "15.16"

  on_arm do
    sha256 "ccb717659156a7c66d3ae5051650ee74bb43b3cf2e016d6ef152975fcd45a818"

    url "https://github.com/tasks/tasks/releases/download/15.16/tasks-org-15.16.0-mac-aarch64.zip"
  end
  on_intel do
    sha256 "58facc1cf2f7d408c8a196b1736224f61ee90706f095ac97d679276e3626193f"

    url "https://github.com/tasks/tasks/releases/download/15.16/tasks-org-15.16.0-mac-amd64.zip"
  end

  name "Tasks.org"
  desc "Open-source to-do list and task manager"
  homepage "https://tasks.org/"

  livecheck do
    url "https://github.com/tasks/tasks"
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Tasks.org.app"

  zap trash: [
    "~/Library/Application Support/Tasks.org",
    "~/Library/Caches/org.tasks",
    "~/Library/Preferences/org.tasks.plist",
    "~/Library/Saved Application State/org.tasks.savedState",
  ]
end
