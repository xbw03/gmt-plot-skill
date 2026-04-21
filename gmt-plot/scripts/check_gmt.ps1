$gmt = Get-Command gmt -ErrorAction SilentlyContinue
if (-not $gmt) {
  Write-Error "GMT is not installed or not available on PATH."
  exit 1
}

Write-Host "GMT executable: $($gmt.Source)"
gmt --version

