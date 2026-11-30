#!/usr/bin/env nu

# O+ Connect's newest downloads, for the oplusconnect cask (tracking = "script").
# Prints {version, downloads: [{url, sha256}]} as JSON, one download per `url` line
# of Casks/oplusconnect.rb, in the same order (on_arm, then on_intel).

# The download service connect.oppo.com's own download page calls.
const api = "https://connect.oppo.com/api/v2/updatePackage/queryUrl"
const server = "connect.oppo.com"
const app_id = "pc-web"
# The key the download page signs its requests with. It ships in the page's public
# JavaScript (static/request-*.js), so every visitor's browser sends the same.
const key = "c9412a3fc35f465ca5abe7001bc48d20"
# In the order of the cask's `url` lines.
const platforms = ["macos-arm" "macos-x64"]

# The `sign` header the download page sends: the SHA-256 of the query parameters
# sorted by name and joined as `k=v&k=v`, then `ts`, then the page's key.
export def sign [params: record, ts: string]: nothing -> string {
  let query = ($params | transpose key value | sort-by key | each {|p| $"($p.key)=($p.value)" } | str join "&")
  $"($query)($ts)($key)" | hash sha256
}

# The newest download the service offers for `platform`: {version, url, sha256}.
export def query [platform: string]: nothing -> record {
  let params = { platform: $platform, serverName: $server }
  let ts = (date now | format date "%s")
  let headers = [appId $app_id ts $ts sign (sign $params $ts)]
  let r = (http get --max-time 60sec --headers $headers $"($api)?($params | url build-query)")
  let data = ($r | get --optional data)
  if ($r | get --optional code) != 200 or $data == null {
    error make { msg: $"download service refused ($platform): ($r | to json --raw | str substring 0..<200)" }
  }
  { version: $data.version, url: $data.downloadUrl, sha256: $data.sha256 }
}

# One download per platform, all of one version: while upstream publishes one
# platform before another, the two would disagree, and the cask must not mix them.
export def latest [found: list<record>]: nothing -> record {
  let versions = ($found | get version | uniq)
  if ($versions | length) != 1 {
    error make { msg: $"platforms disagree on the version: ($platforms | zip ($found | get version) | each {|p| $"($p.0) ($p.1)" } | str join ', ')" }
  }
  { version: ($versions | first), downloads: ($found | select url sha256) }
}

def main [] {
  latest ($platforms | each {|p| query $p }) | to json --raw | print
}
