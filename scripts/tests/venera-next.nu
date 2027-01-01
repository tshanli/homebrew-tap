use ../upstreams/venera-next.nu *

def asset [name: string, digest: string] {
  { name: $name, digest: $digest, browser_download_url: $"https://github.test/v1.22.0/($name)" }
}

def test-venera-next-version-includes-the-build-number [] {
  let r = (latest { tag_name: "v1.22.0", assets: [
    (asset "VeneraNext-ios-1.22.0+261.ipa" "sha256:bb")
    (asset "VeneraNext-1.22.0+261.dmg" "sha256:aa")
  ] })
  assert equal $r {
    version: "1.22.0+261"
    downloads: [{ url: "https://github.test/v1.22.0/VeneraNext-1.22.0+261.dmg", sha256: "aa" }]
  }
}

def test-venera-next-fails-without-a-dmg [] {
  let r = (try { latest { tag_name: "v1.22.0", assets: [] }; "no error" } catch {|e| $e.msg })
  assert str contains $r "no macOS DMG"
}
