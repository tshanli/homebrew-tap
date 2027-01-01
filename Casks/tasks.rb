cask "tasks" do
  version "15.16.1"

  on_arm do
    sha256 "62042f40c1b7d88ff33491101198218c0834e771b3539a9f8126bb1536fdba57"

    url "https://github.com/tasks/tasks/releases/download/15.16.1/tasks-org-15.16.1-mac-aarch64.zip"
  end
  on_intel do
    sha256 "da624e0c904e986abd846be5bb6f18141eff82f360e909ca9621a3e2d4ff9565"

    url "https://github.com/tasks/tasks/releases/download/15.16.1/tasks-org-15.16.1-mac-amd64.zip"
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
