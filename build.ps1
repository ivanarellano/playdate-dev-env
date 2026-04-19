# build.ps1 - Place this in the ROOT of your game repo
# Usage: .\build.ps1 [GameName] [-Run]
# Examples:
#   .\build.ps1                    # builds MyGame.pdx
#   .\build.ps1 CoolGame           # builds CoolGame.pdx
#   .\build.ps1 CoolGame -Run      # builds and opens in Simulator

param(
    [string]$GameName = "MyGame",
    [switch]$Run
)

$SDKPath = $env:PLAYDATE_SDK_PATH
if (-not $SDKPath) {
    Write-Host "ERROR: PLAYDATE_SDK_PATH is not set." -ForegroundColor Red
    Write-Host "       Run bootstrap-playdate.ps1 first, then restart your terminal." -ForegroundColor Yellow
    exit 1
}

$pdc    = "$SDKPath\bin\pdc.exe"
$sim    = "$SDKPath\bin\PlaydateSimulator.exe"
$output = "$GameName.pdx"

if (-not (Test-Path $pdc)) {
    Write-Host "ERROR: pdc.exe not found at $pdc" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path "Source\main.lua")) {
    Write-Host "ERROR: Source\main.lua not found." -ForegroundColor Red
    Write-Host "       Run this script from the root of your game repo." -ForegroundColor Yellow
    exit 1
}

Write-Host "Building $output..." -ForegroundColor Cyan
& $pdc Source $output

if ($LASTEXITCODE -eq 0) {
    Write-Host "[OK] Build successful -> $output" -ForegroundColor Green
    if ($Run) {
        Write-Host "Launching Simulator..." -ForegroundColor Cyan
        Start-Process $sim $output
    } else {
        Write-Host "Tip: run '.\build.ps1 $GameName -Run' to also open the Simulator." -ForegroundColor DarkGray
    }
} else {
    Write-Host "[FAIL] Build failed. Check the errors above." -ForegroundColor Red
    exit 1
}
