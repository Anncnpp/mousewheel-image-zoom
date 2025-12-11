# Quick update script - Build and copy to Obsidian

Write-Host "=== Quick Update ===" -ForegroundColor Green

# Build
Write-Host "Building plugin..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build successful!" -ForegroundColor Green
    
    # Get vault path
    $vaultPath = Get-Content "vault-path.txt" -Raw | ForEach-Object { $_.Trim() }
    $pluginDir = Join-Path $vaultPath ".obsidian\plugins\mousewheel-image-zoom"
    
    # Copy files
    Copy-Item "main.js" $pluginDir -Force
    Copy-Item "manifest.json" $pluginDir -Force
    Copy-Item "styles.css" $pluginDir -Force
    
    Write-Host ""
    Write-Host "=== Update Complete! ===" -ForegroundColor Green
    Write-Host "Files copied to: $pluginDir" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "In Obsidian:" -ForegroundColor Yellow
    Write-Host "- Press Ctrl+R to reload" -ForegroundColor White
    Write-Host "- Or disable and re-enable the plugin" -ForegroundColor White
} else {
    Write-Host "Build failed!" -ForegroundColor Red
}