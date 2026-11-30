cask "oplusconnect" do
  version "17.100.11"

  on_arm do
    sha256 "ee4f39516ea74f257112890351b818bb97a814352442a84683f7af8caab750af"

    url "https://pc-assistant-eu.allawnofs.com/uploads/web/dmg/2026/11/20/18/27/49/OplusConnect_17.100.11_arm64_export_261119143538_b8700cc065.dmg",
        verified: "pc-assistant-eu.allawnofs.com/"
  end
  on_intel do
    sha256 "c6a46b90a825926bd5cd7cf5c4fae471c92af10c787b32b34483dc5f2cc9f92d"

    url "https://pc-assistant-eu.allawnofs.com/uploads/web/dmg/2026/11/20/18/24/00/OplusConnect_17.100.11_x64_export_261119143540_b8700cc065.dmg",
        verified: "pc-assistant-eu.allawnofs.com/"
  end

  name "O+ Connect"
  desc "File transfer and phone control for OPPO, OnePlus and realme devices"
  homepage "https://connect.oppo.com/"

  auto_updates true
  depends_on :macos

  app "O+Connect.app"

  uninstall launchctl: [
              "com.oplus.dsp.core",
              "com.oplus.dsp.rc",
            ],
            quit:      "com.oplus.devicespace"

  zap trash: [
    "~/Library/Application Support/devicespace",
    "~/Library/Application Support/O+Connect",
    "~/Library/Containers/com.oplus.devicespace.extension",
    "~/Library/Logs/devicespace",
    "~/Library/Logs/devicespace-daemon",
    "~/Library/Preferences/com.oplus.devicespace.plist",
    "~/Library/Saved Application State/com.oplus.devicespace.savedState",
  ]
end
