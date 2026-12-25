# Download the latest Windows installer from the official CodeSaathi releases repository.
$ErrorActionPreference = 'Stop'
$repo = 'Code-withAnsh/js-arena-releases'
try {
  $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers @{ Accept = 'application/vnd.github+json'; 'User-Agent' = 'CodeSaathi-Installer' }
  $asset = $release.assets | Where-Object { $_.name -like '*-win-setup.exe' } | Select-Object -First 1
  if (-not $asset) { throw 'The latest release does not have a Windows installer yet.' }
  if ($asset.digest -notmatch '^sha256:[a-fA-F0-9]{64}$') { throw 'The installer checksum is not available.' }
  $file = Join-Path $env:TEMP $asset.name
  Write-Host 'Downloading CodeSaathi. This may take a few minutes...'
  Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $file
  $actual = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash
  if ($actual -ne $asset.digest.Substring(7)) { Remove-Item -LiteralPath $file -Force; throw 'Installer checksum did not match. Download stopped.' }
  Write-Host 'Download verified. Opening the installer...'
  Start-Process -FilePath $file
} catch {
  Write-Error "Installation could not start: $_"
}
