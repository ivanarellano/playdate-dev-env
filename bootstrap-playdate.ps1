# bootstrap-playdate.ps1
# Run once on each Windows machine to set up Playdate dev environment
# Requires: Git, VS Code, PowerShell 5+
# Usage: Right-click > "Run with PowerShell" (as Administrator), or:
#        powershell -ExecutionPolicy Bypass -File .\bootstrap-playdate.ps1

$SDKPath = "C:\PlaydateSDK"

Write-Host "=== Playdate Dev Environment Bootstrap ===" -ForegroundColor Yellow
Write-Host ""

# 1. Check for SDK
if (-not (Test-Path "$SDKPath\bin\pdc.exe")) {
    Write-Host "[MISSING] Playdate SDK not found at $SDKPath." -ForegroundColor Red
    Write-Host "  Download from https://play.date/dev/ and install to C:\PlaydateSDK" -ForegroundColor Cyan
    Write-Host "  Then re-run this script." -ForegroundColor Cyan
    exit 1
} else {
    Write-Host "[OK] Playdate SDK found at $SDKPath" -ForegroundColor Green
}

# 2. Set PLAYDATE_SDK_PATH as a permanent user environment variable
[System.Environment]::SetEnvironmentVariable("PLAYDATE_SDK_PATH", $SDKPath, "User")
$env:PLAYDATE_SDK_PATH = $SDKPath
Write-Host "[OK] PLAYDATE_SDK_PATH set to $SDKPath" -ForegroundColor Green

# 3. Add pdc to PATH (user scope)
$currentPath = [System.Environment]::GetEnvironmentVariable("PATH", "User")
$pdcBin = "$SDKPath\bin"
if ($currentPath -notlike "*$pdcBin*") {
    [System.Environment]::SetEnvironmentVariable("PATH", "$currentPath;$pdcBin", "User")
    $env:PATH += ";$pdcBin"
    Write-Host "[OK] Added $pdcBin to PATH" -ForegroundColor Green
} else {
    Write-Host "[OK] $pdcBin already in PATH" -ForegroundColor Green
}

# 4. Check VS Code is available
if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
    Write-Host "[WARN] VS Code 'code' command not found in PATH." -ForegroundColor Yellow
    Write-Host "       Install VS Code and enable 'Add to PATH' option, then re-run." -ForegroundColor Yellow
} else {
    # Install recommended VS Code extensions
    $extensions = @(
        "sumneko.lua",           # Lua LSP — autocomplete, diagnostics
        "eamodio.gitlens",       # Git history and blame
        "ms-vscode.powershell"   # PowerShell scripting support
    )

    Write-Host ""
    Write-Host "Installing VS Code extensions..." -ForegroundColor Yellow
    foreach ($ext in $extensions) {
        Write-Host "  Installing $ext..."
        code --install-extension $ext --force 2>$null
    }
    Write-Host "[OK] VS Code extensions installed" -ForegroundColor Green
}

# 5. Verify Git
if (Get-Command git -ErrorAction SilentlyContinue) {
    $gitVersion = git --version
    Write-Host "[OK] $gitVersion" -ForegroundColor Green
} else {
    Write-Host "[WARN] Git not found in PATH — install from https://git-scm.com" -ForegroundColor Yellow
}

# 6. Summary
Write-Host ""
Write-Host "=== Bootstrap complete! ===" -ForegroundColor Yellow
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Restart your terminal (or VS Code) to pick up the new PATH"
Write-Host "  2. Clone or create your game repo:"
Write-Host "     git clone https://github.com/YOU/YOUR-GAME.git"
Write-Host "  3. Copy build.ps1 and .gitignore from this repo into your game repo"
Write-Host "  4. Build your game:"
Write-Host "     .\build.ps1"
Write-Host ""
Write-Host "Simulator location: $SDKPath\bin\PlaydateSimulator.exe"
