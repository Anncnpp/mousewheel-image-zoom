# Obsidian Plugin Development Setup Script

Write-Host "Setting up Obsidian plugin development environment..." -ForegroundColor Green

# Common Obsidian plugin directory locations
$possiblePaths = @(
    "$env:APPDATA\obsidian",
    "$env:LOCALAPPDATA\obsidian", 
    "$env:USERPROFILE\Documents\Obsidian Vault\.obsidian\plugins"
)

Write-Host "`nLooking for Obsidian directories:" -ForegroundColor Yellow
foreach ($path in $possiblePaths) {
    if (Test-Path $path) {
        Write-Host "Found: $path" -ForegroundColor Green
    } else {
        Write-Host "Not found: $path" -ForegroundColor Red
    }
}

Write-Host "`nTo find your Obsidian vault plugins directory:" -ForegroundColor Yellow
Write-Host "1. Open Obsidian" -ForegroundColor White
Write-Host "2. Go to Settings (Ctrl+,)" -ForegroundColor White  
Write-Host "3. Click 'Community plugins'" -ForegroundColor White
Write-Host "4. Click 'Open plugins folder' button" -ForegroundColor White

Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Create a folder named 'mousewheel-image-zoom' in your plugins directory" -ForegroundColor White
Write-Host "2. Copy main.js and manifest.json to that folder" -ForegroundColor White
Write-Host "3. Restart Obsidian or reload plugins" -ForegroundColor White