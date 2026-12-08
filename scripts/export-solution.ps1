# Export the LabSampleTracker solution from Lab Dev and unpack it into solutions/ for Git.
# Usage (from the repo root):  .\scripts\export-solution.ps1
$ErrorActionPreference = 'Stop'
$pac = "$env:APPDATA\Code\User\globalStorage\microsoft-isvexptools.powerplatform-vscode\pac\tools\pac.exe"
if (-not (Test-Path $pac)) { $pac = 'pac' }   # fall back to pac on PATH
$root = Split-Path $PSScriptRoot -Parent
$zip  = Join-Path $root 'LabSampleTracker.zip'

& $pac org select --environment https://org0588a237.crm.dynamics.com/
& $pac solution export --name LabSampleTracker --path $zip --overwrite
& $pac solution unpack --zipfile $zip --folder (Join-Path $root 'solutions\LabSampleTracker') --allowDelete --allowWrite --processCanvasApps
Remove-Item $zip
Write-Host "`nDone. Review with 'git status', then commit." -ForegroundColor Green
