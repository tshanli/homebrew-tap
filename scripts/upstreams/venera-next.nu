#!/usr/bin/env nu

# VeneraNext's newest macOS download, for the venera-next cask (tracking = "script").
# Prints {version, downloads: [{url, sha256}]} as JSON.
#
# Upstream tags a release `v1.22.0` but names its DMG `VeneraNext-1.22.0+261.dmg`,
# so the build number in the cask's URL cannot be derived from the tag.

const repo = "CyrilPeng/Venera-Next"
const dmg = '^VeneraNext-(?<version>[0-9.]+\+[0-9]+)\.dmg$'

# The release's {version, downloads} for `release` (a GitHub release record).
export def latest [release: record]: nothing -> record {
  let asset = ($release.assets | where {|a| $a.name =~ $dmg } | get --optional 0)
  if $asset == null {
    error make { msg: $"release ($release.tag_name) has no macOS DMG" }
  }
  let digest = ($asset | get --optional digest | default "")
  if not ($digest | str starts-with "sha256:") {
    error make { msg: $"asset ($asset.name) has no sha256 digest" }
  }
  {
    version: ($asset.name | parse --regex $dmg | first | get version)
    downloads: [{ url: $asset.browser_download_url, sha256: ($digest | str replace "sha256:" "") }]
  }
}

def main [] {
  latest (http get --max-time 60sec $"https://api.github.com/repos/($repo)/releases/latest") | to json --raw | print
}
