# PowerShell script to find all chain-specific dependencies in the Xibit fork
# Usage: .\find-chain-dependencies.ps1

Write-Host "Searching for Vitruveo chain dependencies..." -ForegroundColor Cyan
Write-Host ""

# Find all Vitruveo references
Write-Host "=== Vitruveo References ===" -ForegroundColor Yellow
Get-ChildItem -Recurse -Include *.ts,*.tsx,*.js,*.json,*.md -Exclude node_modules,*.min.js | 
    Select-String -Pattern "vitruveo" -CaseSensitive:$false | 
    Select-Object -First 50 Path, LineNumber, Line

Write-Host ""
Write-Host "=== RPC Endpoints ===" -ForegroundColor Yellow
Get-ChildItem -Recurse -Include *.ts,*.tsx,*.js -Exclude node_modules,*.min.js | 
    Select-String -Pattern "rpc\.vitruveo|test-rpc\.vitruveo" -CaseSensitive:$false | 
    Select-Object Path, LineNumber, Line

Write-Host ""
Write-Host "=== Chain IDs (14333, 1490) ===" -ForegroundColor Yellow
Get-ChildItem -Recurse -Include *.ts,*.tsx,*.js -Exclude node_modules,*.min.js | 
    Select-String -Pattern "14333|1490" | 
    Select-Object Path, LineNumber, Line

Write-Host ""
Write-Host "=== Explorer URLs ===" -ForegroundColor Yellow
Get-ChildItem -Recurse -Include *.ts,*.tsx,*.js -Exclude node_modules,*.min.js | 
    Select-String -Pattern "explorer\.vitruveo" -CaseSensitive:$false | 
    Select-Object Path, LineNumber, Line

Write-Host ""
Write-Host "=== Hardhat Network Configs ===" -ForegroundColor Yellow
Get-ChildItem -Recurse -Include hardhat.config.js | 
    ForEach-Object { 
        Write-Host "Found: $($_.FullName)" -ForegroundColor Green
    }

Write-Host ""
Write-Host "Search complete!" -ForegroundColor Green


