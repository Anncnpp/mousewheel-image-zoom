# Obsidian Plugin Installation Script
param(
    [string]$VaultPath = ""
)

Write-Host "Obsidian Plugin Installation Script" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green

# If no vault path provided, try to find it
if ([string]::IsNullOrEmpty($VaultPath)) {
    Write-Host "`nPlease provide your Obsidian vault path as a parameter:" -ForegroundColor Yellow
    Write-Host "Example: .\install-plugin.ps1 -VaultPath 'C:\Users\YourName\Documents\MyVault'" -ForegroundColor White
    Write-Host "`nTo find your vault path:" -ForegroundColor Cyan
    Write-Host "1. Open Obsidian" -ForegroundColor White
    Write-Host "2. Settings (Ctrl+,) → About → Vault path" -ForegroundColor White
    Write-Host "3. Or Settings → Community plugins → Open plugins folder" -ForegroundColor White
    exit 1
}

# Construct plugin directory path
$pluginDir = Join-Path $VaultPath ".obsidian\plugins\mousewheel-image-zoom"

Write-Host "`nPlugin directory: $pluginDir" -ForegroundColor Cyan

# Create plugin directory if it doesn't exist
if (!(Test-Path $pluginDir)) {
    Write-Host "Creating plugin directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $pluginDir -Force | Out-Null
    Write-Host "Created: $pluginDir" -ForegroundColor Green
} else {
    Write-Host "Plugin directory already exists" -ForegroundColor Yellow
}

# Copy required files
$filesToCopy = @("main.js", "manifest.json", "styles.css")

foreach ($file in $filesToCopy) {
    if (Test-Path $file) {
        $destPath = Join-Path $pluginDir $file
        Copy-Item $file $destPath -Force
        Write-Host "Copied: $file" -ForegroundColor Green
    } else {
        Write-Host "Warning: $file not found" -ForegroundColor Red
    }
}

Write-Host "`nInstallation complete!" -ForegroundColor Green
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Open Obsidian" -ForegroundColor White
Write-Host "2. Go to Settings → Community plugins" -ForegroundColor White
Write-Host "3. Find 'Mousewheel Image zoom' and enable it" -ForegroundColor White
Write-Host "4. Configure the plugin settings as needed" -ForegroundColor White

Write-Host "`nFor development:" -ForegroundColor Yellow
Write-Host "- Run 'npm run dev' to watch for changes" -ForegroundColor White
Write-Host "- Use Ctrl+Shift+I in Obsidian to open Developer Tools" -ForegroundColor White
Write-Host "- Reload plugins with Ctrl+R or restart Obsidian" -ForegroundColor White