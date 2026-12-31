$ErrorActionPreference = "Continue"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent $scriptDir
$outDir = Join-Path $root "assets\flags"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$codes = @("ae", "af", "al", "am", "ao", "aq", "ar", "at", "au", "az", "ba", "bd", "be", "bf", "bg", "bi", "bj", "bn", "bo", "br", "bs", "bt", "bw", "by", "bz", "ca", "cd", "cf", "cg", "ch", "ci", "cl", "cm", "cn", "co", "cr", "cu", "cy", "cz", "de", "dj", "dk", "do", "dz", "ec", "ee", "eg", "eh", "er", "es", "et", "fi", "fj", "fk", "fr", "ga", "gb", "ge", "gh", "gl", "gm", "gn", "gq", "gr", "gt", "gw", "gy", "hn", "hr", "ht", "hu", "id", "ie", "il", "in", "iq", "ir", "is", "it", "jm", "jo", "jp", "ke", "kg", "kh", "kp", "kr", "kw", "kz", "la", "lb", "lk", "lr", "ls", "lt", "lu", "lv", "ly", "ma", "md", "me", "mg", "mk", "ml", "mm", "mn", "mr", "mw", "mx", "my", "mz", "na", "nc", "ne", "ng", "ni", "nl", "no", "np", "nz", "om", "pa", "pe", "pg", "ph", "pk", "pl", "pr", "ps", "pt", "py", "qa", "ro", "rs", "ru", "rw", "sa", "sb", "sd", "se", "si", "sk", "sl", "sn", "so", "sr", "ss", "sv", "sy", "sz", "td", "tf", "tg", "th", "tj", "tl", "tm", "tn", "tr", "tt", "tw", "tz", "ua", "ug", "us", "uy", "uz", "ve", "vn", "vu", "xk", "ye", "za", "zm", "zw")
$ok = 0
$fail = 0

foreach ($code in $codes) {
  $url = "https://flagcdn.com/$code.svg"
  $dest = Join-Path $outDir "$code.svg"
  try {
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing -TimeoutSec 15
    $content = Get-Content -Path $dest -Raw -Encoding UTF8
    if ($content -match "<svg" -and (Get-Item $dest).Length -gt 80) {
      $ok++
    } else {
      Remove-Item $dest -Force -ErrorAction SilentlyContinue
      Write-Warning "Invalid SVG content for $code"
      $fail++
    }
  } catch {
    Write-Warning ("Failed $code ($url): " + $_.Exception.Message)
    $fail++
  }
}

Write-Host ("Flags complete: $ok OK, $fail failed.") -ForegroundColor Green
$irPath = Join-Path $outDir "ir.svg"
if (Test-Path $irPath) {
  Write-Host ("Verified ir.svg: {0:N0} bytes" -f (Get-Item $irPath).Length) -ForegroundColor Cyan
} else {
  Write-Warning "ir.svg was not downloaded."
}
