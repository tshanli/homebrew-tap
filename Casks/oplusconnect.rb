cask "oplusconnect" do
  version "16.2.10"

  on_arm do
    sha256 "81ca1c12b6fd7087906faa966452ecc444e6dbe06518779cdfc00d6b9e866fb7"

    url "https://pc-assistant-us.allawnofs.com/uploads/web/dmg/2026/06/13/17/07/57/OplusConnect_16_2_10_arm64_export_260612211223_2ad6568.dmg",
        verified: "pc-assistant-eu.allawnofs.com/"
  end
  on_intel do
    sha256 "cb446e3109f6873965b4c881108a822c0ed0b0547633524b91f3bd3f16e5f260"

    url "https://pc-assistant-us.allawnofs.com/uploads/web/dmg/2026/06/13/17/06/45/OplusConnect_16_2_10_x64_export_260612213743_2ad6568.dmg",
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
