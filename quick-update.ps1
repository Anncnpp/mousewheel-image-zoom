# Quick Update Script - Build and copy to Obsidian
param(
    [string]$VaultPath = ""
)

if ([string]::IsNullOrEmpty($VaultPath)) {
    Write-Host "Please provide your vault path:" -ForegroundColor Red
    Write-Host "Example: .\quick-update.ps1 -VaultPath 'C:\Users\YourName\Documents\MyVault'" -ForegroundColor White
    exit 1
}

Write-Host "Quick Update: Building and copying plugin..." -ForegroundColor Green

# Build the plugin
Write-Host "Building plugin..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build successful!" -ForegroundColor Green
    
    # Copy to plugin directory
    $pluginDir = Join-Path $VaultPath ".obsidian\plugins\mousewheel-image-zoom"
    
    if (!(Test-Path $pluginDir)) {
        New-Item -ItemType Directory -Path $pluginDir -Force | Out-Null
    }
    
    $filesToCopy = @("main.js", "manifest.json", "styles.css")
    
    foreach ($file in $filesToCopy) {
        if (Test-Path $file) {
            $destPath = Join-Path $pluginDir $file
            Copy-Item $file $destPath -Force
            Write-Host "Copied: $file" -ForegroundColor Green
        }
    }
    
    Write-Host "`nUpdate complete!" -ForegroundColor Green
    Write-Host "Reload Obsidian (Ctrl+R) to see changes" -ForegroundColor Cyan
} else {
    Write-Host "Build failed!" -ForegroundColor Red
}