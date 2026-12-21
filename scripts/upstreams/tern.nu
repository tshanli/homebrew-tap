const host = "https://build.stencil.so"

def main [] {
  let build = (http get --max-time 60sec $"($host)/api/products/tern/builds"
    | get builds
    | where channel == stable
    | sort-by published_at
    | last)
  let downloads = ([arm64 x86_64] | each {|arch|
    let name = $"Tern-($build.version)-macos-($arch).zip"
    let file = ($build.files | where name == $name | first)
    { url: $"($host)($file.url)", sha256: $file.sha256 }
  })
  { version: $build.version, downloads: $downloads } | to json --raw | print
}
