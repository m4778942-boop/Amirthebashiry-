# PowerShell script to help set up Windows 10 for remote access and runner
# Run as Administrator

Write-Host "Windows 10 Cloud PC Setup Helper" -ForegroundColor Green

# Check for secrets / env vars (set them manually or from GitHub if using runner)
$tailscaleKey = $env:TAILSCALE_AUTH_KEY
$rustdeskPass = $env:RUSTDESK_PASSWORD

if (-not $tailscaleKey) {
    Write-Host "No TAILSCALE_AUTH_KEY found. Generate one at https://login.tailscale.com/admin/settings/keys and set it." -ForegroundColor Yellow
} else {
    Write-Host "Installing / starting Tailscale..."
    # Assume Tailscale is installed, or download
    if (-not (Get-Command tailscale -ErrorAction SilentlyContinue)) {
        Write-Host "Download Tailscale from https://tailscale.com/download and install first."
    } else {
        & tailscale up --auth-key=$tailscaleKey
    }
}

if (-not $rustdeskPass) {
    Write-Host "Set a permanent password in RustDesk Settings > Security, then store as RUSTDESK_PASSWORD secret." -ForegroundColor Yellow
} else {
    Write-Host "RustDesk password is set. Make sure service is running for unattended access."
}

Write-Host "`nFor GitHub self-hosted runner:"
Write-Host "1. Go to https://github.com/m4778942-boop/Amirthebashiry-/settings/actions/runners"
Write-Host "2. Click New self-hosted runner > Windows x64"
Write-Host "3. Copy and run the commands shown there."
Write-Host "4. Choose to install as service."

Write-Host "`nSetup complete. Install RustDesk from https://rustdesk.com if not done." -ForegroundColor Green
