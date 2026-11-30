use ../upstreams/oplusconnect.nu *

# The value connect.oppo.com's page computes for these parameters at this time:
# sha256("platform=macos-arm&serverName=connect.oppo.com" + "1764515685" + key).
def test-sign-matches-the-download-page [] {
  let s = (sign { serverName: "connect.oppo.com", platform: "macos-arm" } "1764515685")
  assert equal $s "b67c1b7bf871b8dd034db877d436b0947637212262488b1ecd1efaa4a086a0a4"
}

def test-latest-keeps-the-downloads-in-platform-order [] {
  let r = (latest [
    { version: "1.2.3", url: "https://cdn.test/arm.dmg", sha256: "a" }
    { version: "1.2.3", url: "https://cdn.test/x64.dmg", sha256: "b" }
  ])
  assert equal $r { version: "1.2.3", downloads: [{ url: "https://cdn.test/arm.dmg", sha256: "a" } { url: "https://cdn.test/x64.dmg", sha256: "b" }] }
}

def test-latest-fails-when-platforms-disagree-on-the-version [] {
  let r = (try { latest [{ version: "2", url: "u", sha256: "a" } { version: "1", url: "u", sha256: "b" }]; "no error" } catch {|e| $e.msg })
  assert str contains $r "disagree"
}
