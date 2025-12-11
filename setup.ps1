# One-click setup script for Obsidian plugin development

Write-Host "=== Obsidian Plugin Development Setup ===" -ForegroundColor Green
Write-Host ""

# Check if we have the required files
$requiredFiles = @("main.ts", "manifest.json", "package.json")
$missingFiles = @()

foreach ($file in $requiredFiles) {
    if (!(Test-Path $file)) {
        $missingFiles += $file
    }
}

if ($missingFiles.Count -gt 0) {
    Write-Host "Missing required files:" -ForegroundColor Red
    $missingFiles | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    exit 1
}

# Build the plugin first
Write-Host "Step 1: Building the plugin..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed! Please check the errors above." -ForegroundColor Red
    exit 1
}

Write-Host "Build successful!" -ForegroundColor Green
Write-Host ""

# Ask for vault path
Write-Host "Step 2: Obsidian Vault Setup" -ForegroundColor Yellow
Write-Host "Please provide your Obsidian vault path." -ForegroundColor White
Write-Host ""
Write-Host "To find your vault path:" -ForegroundColor Cyan
Write-Host "1. Open Obsidian" -ForegroundColor White
Write-Host "2. Settings (Ctrl+,) → About → Vault path" -ForegroundColor White
Write-Host "3. Copy the path shown there" -ForegroundColor White
Write-Host ""

$vaultPath = Read-Host "Enter your Obsidian vault path"

if ([string]::IsNullOrEmpty($vaultPath) -or !(Test-Path $vaultPath)) {
    Write-Host "Invalid vault path. Please check and try again." -ForegroundColor Red
    exit 1
}

# Install plugin
Write-Host ""
Write-Host "Step 3: Installing plugin to Obsidian..." -ForegroundColor Yellow

$pluginDir = Join-Path $vaultPath ".obsidian\plugins\mousewheel-image-zoom"

if (!(Test-Path $pluginDir)) {
    New-Item -ItemType Directory -Path $pluginDir -Force | Out-Null
    Write-Host "Created plugin directory: $pluginDir" -ForegroundColor Green
}

$filesToCopy = @("main.js", "manifest.json", "styles.css")

foreach ($file in $filesToCopy) {
    if (Test-Path $file) {
        $destPath = Join-Path $pluginDir $file
        Copy-Item $file $destPath -Force
        Write-Host "Copied: $file" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "=== Setup Complete! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Open Obsidian" -ForegroundColor White
Write-Host "2. Go to Settings → Community plugins" -ForegroundColor White
Write-Host "3. Find 'Mousewheel Image zoom' and enable it" -ForegroundColor White
Write-Host "4. Configure the plugin settings" -ForegroundColor White
Write-Host ""
Write-Host "For development:" -ForegroundColor Yellow
Write-Host "- Run: .\dev-mode.ps1 -VaultPath '$vaultPath'" -ForegroundColor White
Write-Host "- Or: .\quick-update.ps1 -VaultPath '$vaultPath'" -ForegroundColor White
Write-Host ""
Write-Host "Test the new auto-paste feature:" -ForegroundColor Cyan
Write-Host "1. Copy an image to clipboard" -ForegroundColor White
Write-Host "2. Paste it in Obsidian (Ctrl+V)" -ForegroundColor White
Write-Host "3. It should automatically have |280 size!" -ForegroundColor White

# Save vault path for future use
$vaultPath | Out-File -FilePath "vault-path.txt" -Encoding UTF8
Write-Host ""
Write-Host "Vault path saved to vault-path.txt for future use" -ForegroundColor Gray