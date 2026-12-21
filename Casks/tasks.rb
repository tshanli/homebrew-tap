cask "tasks" do
  version "15.15"

  on_arm do
    sha256 "a6ed6ff8ef99ee51ea1ba24660c96083d0c8aaaad7a17cad016e862d35162f1d"

    url "https://github.com/tasks/tasks/releases/download/15.15/tasks-org-15.15.0-mac-aarch64.zip"
  end
  on_intel do
    sha256 "8d166bee97c28085d45e297cc907c6b78ca06c9caaef0a5218c2a8b4e23c686e"

    url "https://github.com/tasks/tasks/releases/download/15.15/tasks-org-15.15.0-mac-amd64.zip"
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
