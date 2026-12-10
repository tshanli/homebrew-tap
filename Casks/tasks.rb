cask "tasks" do
  version "15.14.2"

  on_arm do
    sha256 "63645ae5faa1dac6119e73a36a90b5405ad7e98fcaf98ea274223fdc64f1b114"

    url "https://github.com/tasks/tasks/releases/download/#{version}/tasks-org-#{version}-mac-aarch64.zip"
  end
  on_intel do
    sha256 "36aff2c8f1796c5a72e4dfa812be07e296e94ced3626ae7a76056c21e000d29a"

    url "https://github.com/tasks/tasks/releases/download/#{version}/tasks-org-#{version}-mac-amd64.zip"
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
