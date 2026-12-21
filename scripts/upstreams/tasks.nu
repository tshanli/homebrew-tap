#!/usr/bin/env nu

# Tasks.org's newest macOS downloads, for the tasks cask (tracking = "script").
# Prints {version, downloads: [{url, sha256}]} as JSON, one download per `url` line
# of Casks/tasks.rb, in the same order (on_arm, then on_intel).
#
# Upstream tags a release `15.15` but names its assets `tasks-org-15.15.0-mac-*.zip`,
# so the cask's `#{version}` URLs cannot be derived from the tag alone.

const repo = "tasks/tasks"
# In the order of the cask's `url` lines.
const suffixes = ["mac-aarch64.zip" "mac-amd64.zip"]

# The release's {version, downloads} for `release` (a GitHub release record).
export def latest [release: record]: nothing -> record {
  let downloads = ($suffixes | each {|s|
    let asset = ($release.assets | where {|a| $a.name =~ $"^tasks-org-[0-9.]+-($s)$" } | get --optional 0)
    if $asset == null {
      error make { msg: $"release ($release.tag_name) has no asset ending in ($s)" }
    }
    let digest = ($asset | get --optional digest | default "")
    if not ($digest | str starts-with "sha256:") {
      error make { msg: $"asset ($asset.name) has no sha256 digest" }
    }
    { url: $asset.browser_download_url, sha256: ($digest | str replace "sha256:" "") }
  })
  { version: ($release.tag_name | str replace --regex '^v' ''), downloads: $downloads }
}

def main [] {
  latest (http get --max-time 60sec $"https://api.github.com/repos/($repo)/releases/latest") | to json --raw | print
}
