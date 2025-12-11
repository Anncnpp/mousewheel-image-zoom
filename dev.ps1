# Improved development script with auto vault path detection

param(
    [string]$VaultPath = ""
)

# Try to get vault path from saved file if not provided
if ([string]::IsNullOrEmpty($VaultPath) -and (Test-Path "vault-path.txt")) {
    $VaultPath = Get-Content "vault-path.txt" -Raw | ForEach-Object { $_.Trim() }
    Write-Host "Using saved vault path: $VaultPath" -ForegroundColor Cyan
}

if ([string]::IsNullOrEmpty($VaultPath)) {
    Write-Host "No vault path provided. Please run setup.ps1 first or provide path:" -ForegroundColor Red
    Write-Host "Example: .\dev.ps1 -VaultPath 'C:\Users\YourName\Documents\MyVault'" -ForegroundColor White
    exit 1
}

if (!(Test-Path $VaultPath)) {
    Write-Host "Vault path does not exist: $VaultPath" -ForegroundColor Red
    exit 1
}

$pluginDir = Join-Path $VaultPath ".obsidian\plugins\mousewheel-image-zoom"

Write-Host "=== Development Mode ===" -ForegroundColor Green
Write-Host "Vault: $VaultPath" -ForegroundColor Cyan
Write-Host "Plugin: $pluginDir" -ForegroundColor Cyan
Write-Host ""

# Ensure plugin directory exists
if (!(Test-Path $pluginDir)) {
    New-Item -ItemType Directory -Path $pluginDir -Force | Out-Null
    Write-Host "Created plugin directory" -ForegroundColor Yellow
}

# Function to copy files
function Copy-PluginFiles {
    $filesToCopy = @("main.js", "manifest.json", "styles.css")
    $copied = $false
    
    foreach ($file in $filesToCopy) {
        if (Test-Path $file) {
            $destPath = Join-Path $pluginDir $file
            $sourceTime = (Get-Item $file).LastWriteTime
            $destExists = Test-Path $destPath
            
            if (!$destExists -or (Get-Item $destPath).LastWriteTime -lt $sourceTime) {
                Copy-Item $file $destPath -Force
                Write-Host "$(Get-Date -Format 'HH:mm:ss') - Updated: $file" -ForegroundColor Green
                $copied = $true
            }
        }
    }
    
    if ($copied) {
        Write-Host "$(Get-Date -Format 'HH:mm:ss') - Files updated! Reload Obsidian (Ctrl+R)" -ForegroundColor Yellow
    }
}

# Initial copy
Write-Host "Copying initial files..." -ForegroundColor Yellow
Copy-PluginFiles

# Start rollup in watch mode
Write-Host "Starting Rollup in watch mode..." -ForegroundColor Yellow
$rollupProcess = Start-Process -FilePath "npm" -ArgumentList "run", "dev" -NoNewWindow -PassThru

# Watch for file changes
$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = (Get-Location).Path
$watcher.Filter = "main.js"
$watcher.NotifyFilter = [System.IO.NotifyFilters]::LastWrite
$watcher.EnableRaisingEvents = $true

# Register event handler
$action = {
    Start-Sleep -Milliseconds 500  # Debounce
    
    $filesToCopy = @("main.js", "manifest.json", "styles.css")
    $pluginDir = $Event.MessageData
    
    foreach ($file in $filesToCopy) {
        if (Test-Path $file) {
            $destPath = Join-Path $pluginDir $file
            Copy-Item $file $destPath -Force
        }
    }
    
    Write-Host "$(Get-Date -Format 'HH:mm:ss') - Auto-updated files! Reload Obsidian (Ctrl+R)" -ForegroundColor Cyan
}

Register-ObjectEvent -InputObject $watcher -EventName "Changed" -Action $action -MessageData $pluginDir | Out-Null

Write-Host ""
Write-Host "=== Development Mode Active ===" -ForegroundColor Green
Write-Host "- Watching for changes in main.js" -ForegroundColor White
Write-Host "- Files auto-copy to Obsidian on change" -ForegroundColor White
Write-Host "- Press Ctrl+C to stop" -ForegroundColor White
Write-Host "- In Obsidian: Ctrl+R to reload plugins" -ForegroundColor White
Write-Host "- In Obsidian: Ctrl+Shift+I for Developer Tools" -ForegroundColor White
Write-Host ""

try {
    while ($true) {
        Start-Sleep -Seconds 2
        
        # Check if rollup process is still running
        if ($rollupProcess.HasExited) {
            Write-Host "Rollup process has stopped. Restarting..." -ForegroundColor Yellow
            $rollupProcess = Start-Process -FilePath "npm" -ArgumentList "run", "dev" -NoNewWindow -PassThru
        }
    }
} catch {
    Write-Host "Stopping development mode..." -ForegroundColor Yellow
} finally {
    # Cleanup
    $watcher.Dispose()
    if (!$rollupProcess.HasExited) {
        $rollupProcess.Kill()
    }
    Write-Host "Development mode stopped." -ForegroundColor Gray
}