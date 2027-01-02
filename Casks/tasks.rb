cask "tasks" do
  version "15.16.2"

  on_arm do
    sha256 "550d739a96d79075dc559550a713f8d97ab3a7eb546b7e36212ae81572495e89"

    url "https://github.com/tasks/tasks/releases/download/15.16.2/tasks-org-15.16.2-mac-aarch64.zip"
  end
  on_intel do
    sha256 "07c7295813cac18748f11258757bba9e001c922b9319e2c02cbb9886b112e072"

    url "https://github.com/tasks/tasks/releases/download/15.16.2/tasks-org-15.16.2-mac-amd64.zip"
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
