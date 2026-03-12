# --- CONFIGURATION ---
$WebsiteDir = "website"    # Folder to serve via HTTP
$HTTPPort = 80             # Port for HTTP server

# --- CHECK DIRECTORIES ---
if (-not (Test-Path -Path $WebsiteDir)) { New-Item -ItemType Directory -Path $WebsiteDir | Out-Null }

# --- START HTTP SERVER ---
Write-Host "Starting HTTP server on port $HTTPPort (from $WebsiteDir)..." -ForegroundColor Cyan

.\Tiny.exe .\website\ $HTTPPort

# --- KEEP SCRIPT RUNNING (Ctrl+C to exit) ---
Write-Host "Enter 'stop' to stop all services..." -ForegroundColor Yellow
while ($true) {
    # Prompt for user input
    $userInput = Read-Host "Enter 'stop' to stop services (or press Enter to continue)"

    # Check if user entered "stop" (case-insensitive)
    if ($userInput -eq "stop") {
        Write-Host "Stopping services..." -ForegroundColor Red

        try {
            # Stop Tiny.exe process (force kill if needed)
            $process = Get-Process -Name "Tiny" -ErrorAction SilentlyContinue
            if ($process) {
                Write-Host "Stopping Tiny.exe process..." -ForegroundColor Yellow
                Stop-Process -Name "Tiny" -Force -ErrorAction Stop
            } else {
                Write-Host "Tiny.exe not running, skipping process stop." -ForegroundColor Yellow
            }

            # Clean up and exit
            Write-Host "All services stopped. Exiting script." -ForegroundColor Green
            exit
        }
        catch {
            Write-Host "Error stopping services: $_" -ForegroundColor Red
        }
    }
    else {
        # Show message and continue waiting
        Write-Host "Please enter 'stop' to stop the services." -ForegroundColor Yellow
    }
}