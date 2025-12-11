# Development Mode Script for Obsidian Plugin
param(
    [string]$VaultPath = ""
)

if ([string]::IsNullOrEmpty($VaultPath)) {
    Write-Host "Please provide your vault path:" -ForegroundColor Red
    Write-Host "Example: .\dev-mode.ps1 -VaultPath 'C:\Users\YourName\Documents\MyVault'" -ForegroundColor White
    exit 1
}

$pluginDir = Join-Path $VaultPath ".obsidian\plugins\mousewheel-image-zoom"

Write-Host "Starting development mode..." -ForegroundColor Green
Write-Host "Plugin directory: $pluginDir" -ForegroundColor Cyan
Write-Host "Watching for changes..." -ForegroundColor Yellow

# Function to copy files
function Copy-PluginFiles {
    $filesToCopy = @("main.js", "manifest.json", "styles.css")
    
    foreach ($file in $filesToCopy) {
        if (Test-Path $file) {
            $destPath = Join-Path $pluginDir $file
            Copy-Item $file $destPath -Force
            Write-Host "Updated: $file" -ForegroundColor Green
        }
    }
}

# Initial copy
Copy-PluginFiles

# Start rollup in watch mode in background
Write-Host "Starting Rollup in watch mode..." -ForegroundColor Yellow
Start-Process -FilePath "npm" -ArgumentList "run", "dev" -NoNewWindow

# Watch for file changes
$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = (Get-Location).Path
$watcher.Filter = "main.js"
$watcher.NotifyFilter = [System.IO.NotifyFilters]::LastWrite

# Register event handler
Register-ObjectEvent -InputObject $watcher -EventName "Changed" -Action {
    Start-Sleep -Milliseconds 500  # Debounce
    Write-Host "Detected change in main.js, copying to plugin directory..." -ForegroundColor Cyan
    
    $pluginDir = $Event.MessageData
    $filesToCopy = @("main.js", "manifest.json", "styles.css")
    
    foreach ($file in $filesToCopy) {
        if (Test-Path $file) {
            $destPath = Join-Path $pluginDir $file
            Copy-Item $file $destPath -Force
            Write-Host "Updated: $file" -ForegroundColor Green
        }
    }
    
    Write-Host "Files updated! Reload Obsidian to see changes." -ForegroundColor Yellow
} -MessageData $pluginDir

$watcher.EnableRaisingEvents = $true

Write-Host "`nDevelopment mode active!" -ForegroundColor Green
Write-Host "- Files will be automatically copied when main.js changes" -ForegroundColor White
Write-Host "- Press Ctrl+C to stop" -ForegroundColor White
Write-Host "- In Obsidian: Ctrl+R to reload plugins" -ForegroundColor White

try {
    while ($true) {
        Start-Sleep -Seconds 1
    }
} finally {
    $watcher.Dispose()
}