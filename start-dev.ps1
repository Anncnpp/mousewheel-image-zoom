# Start development mode with saved vault path

$vaultPath = Get-Content "vault-path.txt" -Raw | ForEach-Object { $_.Trim() }

Write-Host "=== Starting Development Mode ===" -ForegroundColor Green
Write-Host "Vault: $vaultPath" -ForegroundColor Cyan
Write-Host ""

$pluginDir = Join-Path $vaultPath ".obsidian\plugins\mousewheel-image-zoom"

# Function to copy files
function Copy-PluginFiles {
    $filesToCopy = @("main.js", "manifest.json", "styles.css")
    
    foreach ($file in $filesToCopy) {
        if (Test-Path $file) {
            $destPath = Join-Path $pluginDir $file
            Copy-Item $file $destPath -Force
            Write-Host "$(Get-Date -Format 'HH:mm:ss') - Updated: $file" -ForegroundColor Green
        }
    }
    Write-Host "$(Get-Date -Format 'HH:mm:ss') - Files updated! Reload Obsidian (Ctrl+R)" -ForegroundColor Yellow
}

# Start rollup in watch mode
Write-Host "Starting Rollup watch mode..." -ForegroundColor Yellow
Start-Process -FilePath "npm" -ArgumentList "run", "dev" -NoNewWindow

# Watch for file changes
$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = (Get-Location).Path
$watcher.Filter = "main.js"
$watcher.NotifyFilter = [System.IO.NotifyFilters]::LastWrite
$watcher.EnableRaisingEvents = $true

Register-ObjectEvent -InputObject $watcher -EventName "Changed" -Action {
    Start-Sleep -Milliseconds 500
    
    $filesToCopy = @("main.js", "manifest.json", "styles.css")
    $pluginDir = $Event.MessageData
    
    foreach ($file in $filesToCopy) {
        if (Test-Path $file) {
            $destPath = Join-Path $pluginDir $file
            Copy-Item $file $destPath -Force
        }
    }
    
    Write-Host "$(Get-Date -Format 'HH:mm:ss') - Auto-updated! Reload Obsidian (Ctrl+R)" -ForegroundColor Cyan
} -MessageData $pluginDir | Out-Null

Write-Host ""
Write-Host "=== Development Mode Active ===" -ForegroundColor Green
Write-Host "- Watching for changes..." -ForegroundColor White
Write-Host "- Auto-copy to Obsidian on file change" -ForegroundColor White
Write-Host "- Press Ctrl+C to stop" -ForegroundColor White
Write-Host "- In Obsidian: Ctrl+R to reload" -ForegroundColor White
Write-Host "- In Obsidian: Ctrl+Shift+I for DevTools" -ForegroundColor White
Write-Host ""

try {
    while ($true) {
        Start-Sleep -Seconds 2
    }
} finally {
    $watcher.Dispose()
}