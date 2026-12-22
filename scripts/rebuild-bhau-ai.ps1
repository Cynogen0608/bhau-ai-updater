# BHAU AI local backup + rebuild helper
# Run from C:\Users\Admin\BHAU_AI with the project venv activated.
# This script backs up the previous packaged app, rebuilds the dashboard,
# restores the existing bot folder and local credentials, then verifies both EXEs.
# Credentials are copied locally only and are never uploaded by this script.

$ErrorActionPreference = "Stop"
$projectRoot = (Get-Location).Path
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$distRoot = Join-Path $projectRoot "dist"
$oldApp = Join-Path $distRoot "BHAU AI"
$backupApp = Join-Path $distRoot ("BHAU AI_BACKUP_" + $stamp)
$newApp = Join-Path $distRoot "BHAU AI"

if (!(Test-Path (Join-Path $projectRoot "dashboard\app.py"))) {
    throw "dashboard\app.py not found. Run this script from the BHAU_AI project root."
}
if (!(Test-Path $oldApp)) {
    throw "Existing dist\BHAU AI package not found. Stopping to avoid losing the known-good bot package."
}

Write-Host "[1/5] Backing up existing package to $backupApp" -ForegroundColor Cyan
Copy-Item $oldApp $backupApp -Recurse -Force

Write-Host "[2/5] Building updated dashboard..." -ForegroundColor Cyan
python -m PyInstaller --noconfirm --clean --onedir --windowed --name "BHAU AI" dashboard\app.py
if ($LASTEXITCODE -ne 0) { throw "PyInstaller build failed. Previous package is preserved at $backupApp" }

Write-Host "[3/5] Restoring existing bot package..." -ForegroundColor Cyan
$botBackup = Join-Path $backupApp "BHAU_AI_Bot"
if (Test-Path $botBackup) {
    Copy-Item $botBackup (Join-Path $newApp "BHAU_AI_Bot") -Recurse -Force
} else {
    throw "Bot backup folder missing. Previous package is preserved at $backupApp"
}

Write-Host "[4/5] Restoring local credentials if present..." -ForegroundColor Cyan
$credentialsBackup = Join-Path $backupApp "credentials"
if (Test-Path $credentialsBackup) {
    Copy-Item $credentialsBackup (Join-Path $newApp "credentials") -Recurse -Force
}

Write-Host "[5/5] Verifying executables..." -ForegroundColor Cyan
$dashboardExe = Join-Path $newApp "BHAU AI.exe"
$botExe = Join-Path $newApp "BHAU_AI_Bot\BHAU_AI_Bot.exe"
if (!(Test-Path $dashboardExe)) { throw "Dashboard EXE missing: $dashboardExe" }
if (!(Test-Path $botExe)) { throw "Bot EXE missing: $botExe" }

Write-Host "SUCCESS: Updated dashboard and existing bot are packaged." -ForegroundColor Green
Write-Host "Dashboard: $dashboardExe"
Write-Host "Bot:       $botExe"
Write-Host "Backup:    $backupApp"
Write-Host "Launch with: Start-Process '$dashboardExe'"
