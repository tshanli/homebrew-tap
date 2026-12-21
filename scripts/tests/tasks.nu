use ../upstreams/tasks.nu *

def asset [name: string, digest: string] {
  { name: $name, digest: $digest, browser_download_url: $"https://github.test/15.15/($name)" }
}

def test-latest-uses-asset-names-not-the-tag [] {
  let r = (latest { tag_name: "15.15", assets: [
    (asset "tasks-org-15.15.0-mac-amd64.zip" "sha256:bb")
    (asset "tasks-org-15.14.2-15.15.0-mac-aarch64.delta" "sha256:cc")
    (asset "tasks-org-15.15.0-mac-aarch64.zip" "sha256:aa")
  ] })
  assert equal $r {
    version: "15.15"
    downloads: [
      { url: "https://github.test/15.15/tasks-org-15.15.0-mac-aarch64.zip", sha256: "aa" }
      { url: "https://github.test/15.15/tasks-org-15.15.0-mac-amd64.zip", sha256: "bb" }
    ]
  }
}

def test-latest-fails-without-a-matching-asset [] {
  let r = (try { latest { tag_name: "15.15", assets: [] }; "no error" } catch {|e| $e.msg })
  assert str contains $r "no asset"
}
