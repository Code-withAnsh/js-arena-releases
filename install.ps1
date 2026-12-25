# Installs the latest JS Arena release on Windows: downloads the setup .exe and runs it.
# Works only once a release has been published and is reachable without login.
# Override the repository with $env:JSARENA_REPO = "owner/name".
$ErrorActionPreference = "Stop"
$repo = if ($env:JSARENA_REPO) { $env:JSARENA_REPO } else { "Code-withAnsh/js-arena-releases" }
try {
  $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers @{ Accept = "application/vnd.github+json" }
} catch {
  Write-Error "No published release found for $repo (or it is private)."
}
$asset = $release.assets | Where-Object { $_.name -like "*win-setup.exe" } | Select-Object -First 1
if (-not $asset) { Write-Error "The latest release has no Windows installer." }
$file = Join-Path $env:TEMP $asset.name
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $file
Write-Host "Downloaded $($asset.name). Starting the installer. Windows may show a SmartScreen warning because the app is unsigned."
Start-Process -FilePath $file
