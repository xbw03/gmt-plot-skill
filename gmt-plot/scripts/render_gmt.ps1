param(
  [Parameter(Mandatory = $true)]
  [string]$ScriptPath,

  [string]$OutputPath
)

if (-not (Test-Path -LiteralPath $ScriptPath)) {
  Write-Error "Script not found: $ScriptPath"
  exit 1
}

$gmt = Get-Command gmt -ErrorAction SilentlyContinue
if (-not $gmt) {
  Write-Error "GMT is not installed or not available on PATH."
  exit 1
}

& $ScriptPath
$status = $LASTEXITCODE
if ($status -ne 0) {
  Write-Error "GMT script failed with exit code $status."
  exit $status
}

if ($OutputPath -and -not (Test-Path -LiteralPath $OutputPath)) {
  Write-Error "Expected output was not created: $OutputPath"
  exit 1
}

if ($OutputPath) {
  Write-Host "Created: $OutputPath"
}

