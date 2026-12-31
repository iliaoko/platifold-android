$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent $scriptDir
$outFile = Join-Path $root "data\countries.geojson"

$urls = @(
  "https://raw.githubusercontent.com/nvkelso/natural-earth-vector/master/geojson/ne_110m_admin_0_countries.geojson",
  "https://cdn.jsdelivr.net/gh/nvkelso/natural-earth-vector@master/geojson/ne_110m_admin_0_countries.geojson"
)

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$downloaded = $false

foreach ($url in $urls) {
  Write-Host "Trying: $url"
  try {
    Invoke-WebRequest -Uri $url -OutFile $outFile -UseBasicParsing -TimeoutSec 30
    $raw = Get-Content -Path $outFile -Raw -Encoding UTF8
    $json = $raw | ConvertFrom-Json
    if ($json.type -eq "FeatureCollection" -and $json.features.Count -ge 150) {
      Write-Host ("OK: Downloaded {0} features ({1:N0} bytes)." -f $json.features.Count, (Get-Item $outFile).Length) -ForegroundColor Green
      $downloaded = $true
      break
    } else {
      Write-Warning "Downloaded file did not look like a full Natural Earth FeatureCollection."
    }
  } catch {
    Write-Warning ("Failed {0}: {1}" -f $url, $_.Exception.Message)
  }
}

if (-not $downloaded) {
  Write-Error "Could not download countries.geojson from any mirror."
  exit 1
}

& (Join-Path $scriptDir "build-world-data.ps1")
